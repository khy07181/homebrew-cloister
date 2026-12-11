cask "cloister" do
  version "1.1.4"
  sha256 "7d6aaced03e235fce39d1332cbc8ab0a03917fb4619202a99d9de4bfd4317104"

  url "https://github.com/khy07181/homebrew-cloister/releases/download/v#{version}/cloister-#{version}.dmg"
  name "Cloister"
  desc "Menu bar focus timer"
  homepage "https://dochigarden.com/cloister/"

  deprecate! date: "2026-12-11", because: "is now distributed only through the Mac App Store"

  auto_updates true
  depends_on macos: :sequoia

  app "Cloister.app"

  caveats <<~EOS
    Cloister 1.2 and later are available only on the Mac App Store:
      https://apps.apple.com/app/id6844333053

    To switch, quit Cloister, run `brew uninstall --cask cloister`, then
    install it from the App Store. Your sessions and settings stay on your Mac.
  EOS
end
