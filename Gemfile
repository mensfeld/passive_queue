source "https://rubygems.org"

gemspec

gem "rake"
gem "minitest"
gem "rack"
# Coverage runs only on Ruby 4.1, so SimpleCov may drop support for other versions
gem "simplecov", install_if: -> { RUBY_ENGINE == "ruby" && RUBY_VERSION.start_with?("4.1.") }
