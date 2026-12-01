cask "shakeout" do
  version "0.2.1"
  sha256 "4a87350b7e8a816dc9c3d85c1364ded1ef5d9f136a7c6e2f191a9ac01416113f"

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
