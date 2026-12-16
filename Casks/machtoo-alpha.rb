cask "machtoo-alpha" do
  version "0.1.0-alpha.1"
  sha256 "08102e45362dd744bfe2fd1f86bb450571f6ea8e6534d23c68b0c8a75324bb2a"

  url "https://github.com/deeyoh/machtoo/releases/download/v#{version}/machtoo-v#{version}.zip"
  name "machtoo"
  desc "Native macOS application"
  homepage "https://github.com/deeyoh/machtoo"

  conflicts_with cask: "machtoo"
  depends_on macos: ">= :tahoe"

  app "machtoo.app"

  caveats <<~EOS
    machtoo is ad-hoc signed and is not notarized by Apple.
    macOS may block its first launch. After attempting to open it,
    check System Settings > Privacy & Security for an Open Anyway option.
    Only approve the application if you trust its source.
  EOS
end
