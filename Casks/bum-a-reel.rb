cask "bum-a-reel" do
  version "0.2.0"
  sha256 "43589b3edccf98fe3b8c2d199ddb1fa49b7663256231cdaf5c609ee7566cf58a"

  url "https://github.com/ibizabroker/bum-a-reel/releases/download/v#{version}/BumAReel-#{version}.dmg"
  name "Bum a Reel"
  desc "Menu bar app that plays short videos in a panel under the notch"
  homepage "https://ibizabroker.github.io/bum-a-reel/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bum a Reel.app"

  uninstall quit: "com.ibizabroker.bumareel"

  zap trash: [
    "~/Library/Application Scripts/com.ibizabroker.bumareel",
    "~/Library/Application Support/com.ibizabroker.bumareel",
    "~/Library/Caches/com.ibizabroker.bumareel",
    "~/Library/Containers/com.ibizabroker.bumareel",
    "~/Library/HTTPStorages/com.ibizabroker.bumareel",
    "~/Library/Preferences/com.ibizabroker.bumareel.plist",
    "~/Library/WebKit/com.ibizabroker.bumareel",
  ]

  caveats <<~EOS
    Bum a Reel is not notarized, so macOS blocks its first launch.
    Open it once, then go to System Settings > Privacy & Security
    and click Open Anyway. Later updates install without this step.
  EOS
end
