cask "shakeout" do
  version "0.2.0"
  sha256 "408e61cbbe8788371338d2b4b18d45a7ab37c7039638da7a5974bf68c4e242af"

  url "https://github.com/roberts-pumpurs/homebrew-tap/releases/download/shakeout-v#{version}/shakeout-#{version}.dmg"
  name "Shakeout"
  desc "Menu bar app that makes you take breaks"
  homepage "https://github.com/roberts-pumpurs/homebrew-tap"

  livecheck do
    url :url
    regex(/^shakeout-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Shakeout.app"

  uninstall quit: "com.pumpurlabs.shakeout"

  zap trash: [
    "~/Library/Application Support/com.pumpurlabs.shakeout",
    "~/Library/Preferences/com.pumpurlabs.shakeout.plist",
  ]
end
