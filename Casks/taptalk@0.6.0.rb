cask "taptalk@0.6.0" do
  version "0.6.0"
  sha256 "ebba698c84ae7c454535d6bbaefaae8e1cc8fd88a805153999bcf92e78518091"

  url "https://github.com/vakharwalad23/tap-talk/releases/download/v#{version}/TapTalk-#{version}.dmg"
  name "TapTalk"
  desc "Local speech-to-text dictation"
  homepage "https://github.com/vakharwalad23/tap-talk"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  conflicts_with cask: "taptalk"

  app "TapTalk.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/TapTalk.app"],
        must_succeed: false
  end

  uninstall quit: "talk.tap.app"

  zap trash: [
        "~/Library/Application Support/FluidAudio/Models/nemotron-multilingual",
        "~/Library/Application Support/FluidAudio/Models/parakeet-eou-streaming",
        "~/Library/Application Support/FluidAudio/Models/parakeet-tdt-0.6b-v3",
        "~/Library/Application Support/talk.tap.app",
        "~/Library/Caches/talk.tap.app",
        "~/Library/HTTPStorages/talk.tap.app",
        "~/Library/Preferences/talk.tap.app.plist",
        "~/Library/Saved Application State/talk.tap.app.savedState",
      ],
      rmdir: [
        "~/Library/Application Support/FluidAudio/Models",
        "~/Library/Application Support/FluidAudio",
      ]
end
