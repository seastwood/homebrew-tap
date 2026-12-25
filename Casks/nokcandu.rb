cask "nokcandu" do
  version "0.17.2"
  sha256 "00d2dd75f8f9b1268d5bf38538330f46aa15d9e90e0868fd83a74f7b0ec43bbf"

  url "https://github.com/seastwood/Nokcandu/releases/download/v#{version}/Nokcandu-#{version}.dmg"
  name "Nokcandu"
  desc "Controller remapper and game streaming client"
  homepage "https://github.com/seastwood/Nokcandu"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Nokcandu updates itself; `brew upgrade --cask --greedy` updates it through Homebrew instead.
  auto_updates true
  depends_on macos: :sonoma

  app "Nokcandu.app"

  uninstall quit: "io.github.seastwood.nokcandu"

  zap trash: [
    "~/Library/Application Support/Nokcandu",
    "~/Library/Caches/io.github.seastwood.nokcandu",
    "~/Library/HTTPStorages/io.github.seastwood.nokcandu",
    "~/Library/Preferences/io.github.seastwood.nokcandu.plist",
    "~/Library/Saved Application State/io.github.seastwood.nokcandu.savedState",
  ]

  caveats <<~EOS
    Nokcandu isn't notarized by Apple yet. The first time you open it, macOS says it
    can't verify the app: click Done, then System Settings → Privacy & Security →
    Open Anyway. This is needed once.

    `brew uninstall --zap` also removes Nokcandu's settings and controller profiles;
    export your profiles first. Windows game apps made by Nokcandu 0.16 and earlier stay
    where they are (Nokcanlaunch manages them now).
  EOS
end
