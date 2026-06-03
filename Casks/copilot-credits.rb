cask "copilot-credits" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/hectorluisjr/copilot-credits/releases/download/v#{version}/Copilot-Credits.app.zip"
  name "Copilot Credits"
  desc "Menu bar tracker for GitHub Copilot credit usage"
  homepage "https://github.com/hectorluisjr/copilot-credits"

  app "Copilot Credits.app"

  # The app is ad-hoc signed (not notarized); strip the Gatekeeper quarantine
  # so it launches without a right-click-to-open prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Copilot Credits.app"]
  end

  uninstall quit: "com.local.copilotcreditsmenubar"
end
