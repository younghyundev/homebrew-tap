cask "jibar" do
  version "0.1.0"
  sha256 "2784579c02b2cf4be7dda1f6a342463a16d04541f6c8e3e179aebe899bd00199"

  url "https://github.com/younghyundev/jibar/releases/download/v#{version}/Jibar-#{version}.zip"
  name "Jibar"
  desc "Unofficial menu bar app and search bar for Jira"
  homepage "https://github.com/younghyundev/jibar"

  depends_on macos: :sequoia

  app "Jibar.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Jibar.app"]
  end

  uninstall quit: "local.jira-app"

  zap trash: "~/Library/Preferences/local.jira-app.plist"

  caveats <<~EOS
    Jibar is not notarized by Apple. This cask removes the quarantine mark so that it opens.
    Unofficial app. Not affiliated with Atlassian.
  EOS
end
