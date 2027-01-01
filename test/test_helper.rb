# frozen_string_literal: true

# Coverage runs only on Ruby 4.1. The Gemfile does not install SimpleCov on other versions
if RUBY_ENGINE == 'ruby' && RUBY_VERSION.start_with?('4.1.')
  require 'simplecov'

  SimpleCov.start do
    enable_coverage :branch
    minimum_coverage line: 95, branch: 90
    skip '/test/'
    skip '/lib/passive_queue/railtie.rb'
    skip '/lib/active_job/'
  end
end

require 'minitest/autorun'
require 'minitest/spec'
require 'passive_queue'

FakeJob = Struct.new(:arguments, :queue_name) do
  def self.name
    'FakeJob'
  end
end
