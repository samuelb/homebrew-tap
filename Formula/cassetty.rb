# Rendered from packaging/homebrew in samuelb/cassetty for each release: edit it there.
class Cassetty < Formula
  desc "Cassette deck music player for the terminal"
  homepage "https://cassetty.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/samuelb/cassetty/releases/download/v0.3.0/cassetty_darwin_arm64.tar.gz"
      sha256 "fcd7c4249df7c5a6b45eea858d2e3417ed9a0ab2ab77f122cdcc898399444b4c"
    end
    on_intel do
      url "https://github.com/samuelb/cassetty/releases/download/v0.3.0/cassetty_darwin_amd64.tar.gz"
      sha256 "9d8f6f8fee2216c923086d297516d245a53747077310e7b5d056374b44e4e5e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/samuelb/cassetty/releases/download/v0.3.0/cassetty_linux_arm64.tar.gz"
      sha256 "c8be98108a0541d567dd3769ff77915f8ed4e8623075ada8efb8762054fb1dbf"
    end
    on_intel do
      url "https://github.com/samuelb/cassetty/releases/download/v0.3.0/cassetty_linux_amd64.tar.gz"
      sha256 "36ba446949c69e3225cd109cdad5bbc44e8a088040e1bfd18309dbee0168154c"
    end
  end

  def install
    bin.install "cassetty"
    # Homebrew keeps README, LICENSE and NOTICE by itself, but not this one.
    prefix.install "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cassetty -version")
  end
end
