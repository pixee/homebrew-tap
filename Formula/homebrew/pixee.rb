class Pixee < Formula
  desc "CLI for the Pixee agentic AppSec platform"
  homepage "https://github.com/pixee/pixee-cli"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pixee/pixee-cli/releases/download/v0.24.0/pixee-darwin-arm64.tar.gz"
      sha256 "0664dd34a252198fa128821506e23e1e46995255a9008895d635358d6a757574"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pixee/pixee-cli/releases/download/v0.24.0/pixee-linux-x64.tar.gz"
      sha256 "ae826c4464206e804cbbb6aaa0af02da222eed7d127c56663e42c9a0729c518d"
    end
    on_arm do
      url "https://github.com/pixee/pixee-cli/releases/download/v0.24.0/pixee-linux-arm64.tar.gz"
      sha256 "88c78bbba031a19b56a110a97ff71c68df2acc9ae295a91af5819e2fcae51209"
    end
  end

  def install
    bin.install "pixee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pixee --version")
  end
end
