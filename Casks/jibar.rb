cask "jibar" do
  version "0.1.14"
  sha256 "b43d7e2369a4ca102cd7b293d6d127e08bf348a424d907cafe71b4f92795c588"

  url "https://github.com/younghyundev/jibar/releases/download/v#{version}/Jibar-#{version}.zip"
  name "Jibar"
  desc "Unofficial menu bar app and search bar for Jira"
  homepage "https://github.com/younghyundev/jibar"

  auto_updates true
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
