cask "ordino" do
  version "0.2.0-beta.3"
  sha256 "2114949db99f83f37b3d59fb685884cf9e620ad7299a3da59c5f6a8b34b1d05c"

  url "https://ordino-app.github.io/ordino-updates/archives/ordino-#{version}.zip"
  name "ordino"
  desc "Arrange every window on your Mac with one keystroke"
  homepage "https://ordino-app.github.io/ordino/"

  livecheck do
    url "https://ordino-app.github.io/ordino-updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "ordino.app"

  zap trash: [
    "~/Library/Caches/io.github.xsugra.ordino",
    "~/Library/HTTPStorages/io.github.xsugra.ordino",
    "~/Library/Preferences/io.github.xsugra.ordino.plist",
  ]

  caveats <<~EOS
    ordino is not notarized by Apple. On first launch macOS blocks it:
    click Done, then System Settings > Privacy & Security > Open Anyway.
    Then allow ordino under Privacy & Security > Accessibility.
  EOS
end
