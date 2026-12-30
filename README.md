# Homebrew tap for Hey Mint

[Hey Mint](https://github.com/shivatmax/hey-mint) is a free, open-source voice assistant that lives in your Mac's notch, with
dictation, meeting notes, a clipboard history and small Mac apps you can add.

```sh
brew install --cask shivatmax/tap/hey-mint
```

It needs a Mac with Apple silicon and macOS 14.2 or later.

- **It updates itself.** This recipe follows new releases once a day.
- **Not notarized by Apple.** Hey Mint is signed with its own certificate. The recipe checks that signature first, then removes the
  "downloaded from the internet" mark from Hey Mint, so it opens without a warning. You can read it in
  [Casks/hey-mint.rb](Casks/hey-mint.rb).
- **To remove it:** `brew uninstall --cask hey-mint`. Add `--zap` to move its settings to the Trash too. Meeting notes and other
  files it made for you stay where they are.

Website: https://hey-mint.pages.dev. Something wrong? [Tell us](https://github.com/shivatmax/hey-mint/issues).
