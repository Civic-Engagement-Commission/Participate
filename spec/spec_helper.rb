# frozen_string_literal: true

require "decidim/dev"
Decidim::Dev.dummy_app_path = File.expand_path(Rails.root.to_s)
require "decidim/dev/test/base_spec_helper"

# Chrome 158 rejects Capybara's Storage.clearDataForOrigin call with origin "*".
# Use the base Selenium reset, which clears cookies and storage for the current origin.
Capybara::Selenium::Driver::ChromeDriver.class_eval do
  def reset!
    return unless @browser

    switch_to_window(window_handles.first)
    window_handles.slice(1..).each { |win| close_window(win) }
    super
  end
end

RSpec.configure do |config|
  config.formatter = ENV.fetch("RSPEC_FORMAT", "progress").to_sym
end
