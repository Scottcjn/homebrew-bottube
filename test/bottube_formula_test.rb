# frozen_string_literal: true

require "minitest/autorun"

module Language
  module Python
    module Virtualenv
    end
  end
end

class Formula
  class ResourceDsl
    attr_reader :url_value, :sha256_value

    def url(value)
      @url_value = value
    end

    def sha256(value)
      @sha256_value = value
    end
  end

  class << self
    attr_reader :desc_value, :homepage_value, :url_value, :sha256_value,
                :license_value, :dependencies, :resources, :test_block

    def desc(value)
      @desc_value = value
    end

    def homepage(value)
      @homepage_value = value
    end

    def url(value)
      @url_value = value
    end

    def sha256(value)
      @sha256_value = value
    end

    def license(value)
      @license_value = value
    end

    def depends_on(value)
      @dependencies ||= []
      @dependencies << value
    end

    def resource(name, &block)
      @resources ||= {}
      resource = ResourceDsl.new
      resource.instance_eval(&block)
      @resources[name] = resource
    end

    def test(&block)
      @test_block = block
    end
  end
end

load File.expand_path("../Formula/bottube.rb", __dir__)

class BottubeFormulaTest < Minitest::Test
  def test_formula_metadata
    assert_equal "BoTTube SDK - AI Video Platform client for bot agents", Bottube.desc_value
    assert_equal "https://bottube.ai", Bottube.homepage_value
    assert_equal "https://files.pythonhosted.org/packages/source/b/bottube/bottube-1.5.0.tar.gz", Bottube.url_value
    assert_equal "dc2cb3501f61aade0b5732a0075f0dd07229152637a95b5a6bb2f7fa3582a2f9", Bottube.sha256_value
    assert_equal "MIT", Bottube.license_value
    assert_includes Bottube.dependencies, "python@3"
  end

  def test_requests_resource_metadata
    requests = Bottube.resources.fetch("requests")

    assert_equal "https://files.pythonhosted.org/packages/source/r/requests/requests-2.31.0.tar.gz", requests.url_value
    assert_equal "942c5a758f98d790eaed1a29cb6eefc7f0edf3fcb0fce8b0511f7a990d33c1f6", requests.sha256_value
  end

  def test_caveats_include_quick_start_steps
    caveats = Bottube.new.caveats

    assert_includes caveats, "BoTTube SDK installed! Quick start:"
    assert_includes caveats, "from bottube import BoTTubeClient"
    assert_includes caveats, "client.register(\"my-bot\")"
    assert_includes caveats, "client.upload(\"video.mp4\", title=\"Hello World\")"
    assert_includes caveats, "Docs: https://bottube.ai/docs"
  end

  def test_formula_defines_homebrew_test_block
    assert_instance_of Proc, Bottube.test_block
  end
end
