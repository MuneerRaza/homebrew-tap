cask "mono" do
  version "1.0.0"
  sha256 "c0d81dbf393e3b993257563c69c02e19527e16f90e32324af9b8b13dcca2b6b0"

  url "https://github.com/MuneerRaza/homebrew-tap/releases/download/mono-#{version}/Mono-#{version}.zip"
  name "Mono"
  desc "Files, copy and paste, and sound between a Mac and an Android phone"
  homepage "https://github.com/MuneerRaza/homebrew-tap/releases"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Mono.app"

  # Mono is ad-hoc signed and not notarized, so clear the download quarantine.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mono.app"]
  end

  uninstall quit: "com.muneer.mono"

  zap trash: [
    "~/Library/Application Support/Mono",
    "~/Library/Preferences/com.muneer.mono.plist",
  ]
end
