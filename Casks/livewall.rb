cask "livewall" do
  version "1.0.0"
  sha256 "434a665c790f6451e247a1ac875e12dc92075da20a17a10195878b1e6c6a0954"

  url "https://github.com/GalileaRestrepo/livewall/releases/download/v#{version}/LiveWall.dmg",
      verified: "github.com/GalileaRestrepo/livewall/"
  name "LiveWall"
  desc "Moving wallpapers that react to the mouse"
  homepage "https://galilearestrepo.github.io/livewall/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LiveWall.app"

  uninstall quit: "io.github.galilearestrepo.livewall"

  zap trash: [
    "~/Library/Application Support/LiveWall",
    "~/Library/Preferences/io.github.galilearestrepo.livewall.plist",
  ]

  caveats <<~TEXT
    macOS blocks LiveWall the first time, because it isn't notarized by Apple yet.
    Open it once, then go to System Settings > Privacy & Security and click Open Anyway.
  TEXT
end
