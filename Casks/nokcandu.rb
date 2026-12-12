cask "nokcandu" do
  version "0.16.4"
  sha256 "1b11ae07d16cb8a527188d7b6d480be53d58854ef9d204666e0a8aabe8875e17"

  url "https://github.com/seastwood/Nokcandu/releases/download/v#{version}/Nokcandu-#{version}.dmg"
  name "Nokcandu"
  desc "Controller remapper, game streaming client and Windows game runner"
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

    `brew uninstall --zap` also removes Nokcandu's settings, controller profiles and
    Wine engines; export your profiles first. Windows games you made with Nokcandu stay
    in ~/Applications/Nokcandu Games.
  EOS
end
