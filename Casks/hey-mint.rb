cask "hey-mint" do
  version "1.22.1"
  sha256 "028c455b7463e215c04c88b596fbe676f310c8c4869dacf1d163e107ba026c05"

  url "https://github.com/shivatmax/hey-mint/releases/download/v#{version}/Hey-Mint-#{version}-arm64.dmg"
  name "Hey Mint"
  desc "Voice assistant that lives in the notch, with dictation and meeting notes"
  homepage "https://hey-mint.pages.dev/"

  livecheck do
    url "https://github.com/shivatmax/hey-mint/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hey Mint.app"
  # Hey Mint is signed with its own certificate, not notarized by Apple. So before it goes to Applications: check that
  # this copy carries that signature, then take away the "downloaded from the internet" mark, for this app only. The
  # one-line installer on the website does the same.
  installer script: {
    executable:   "/usr/bin/codesign",
    args:         [
      "--verify", "--deep", "--strict",
      '-R=identifier "io.github.shivatmax.heymint" and ' \
      'certificate root = H"504c163bab857534fd470c7674d8343f5a28c404"',
      "#{staged_path}/Hey Mint.app"
    ],
    must_succeed: true,
  }
  installer script: {
    executable: "/usr/bin/xattr",
    args:       ["-dr", "com.apple.quarantine", "#{staged_path}/Hey Mint.app"],
  }

  uninstall quit: "io.github.shivatmax.heymint"

  zap trash: [
    "~/Library/Application Support/Hey Mint",
    "~/Library/Caches/io.github.shivatmax.heymint",
    "~/Library/Preferences/io.github.shivatmax.heymint.plist",
  ]

  caveats <<~EOS
    Hey Mint needs macOS 14.2 or later. It is signed, but not notarized by Apple. This cask checks the
    signature, then removes the quarantine mark from Hey Mint so it opens without a warning.

    Hey Mint updates itself. `brew uninstall --zap --cask hey-mint` also moves its settings to the Trash.
    What it made for you, such as meeting notes, stays in your Documents folder.
  EOS
end
