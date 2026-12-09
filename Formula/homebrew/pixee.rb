class Pixee < Formula
  desc "CLI for the Pixee agentic AppSec platform"
  homepage "https://github.com/pixee/pixee-cli"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pixee/pixee-cli/releases/download/v0.25.0/pixee-darwin-arm64.tar.gz"
      sha256 "d2f9714007b13bb66264ee64058c57193ef56eab505cb10d01c36e46106eef77"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pixee/pixee-cli/releases/download/v0.25.0/pixee-linux-x64.tar.gz"
      sha256 "3e105a89f26535a924d6be5f02caad18a2f34b07e198d4e958c8ca562e4ce831"
    end
    on_arm do
      url "https://github.com/pixee/pixee-cli/releases/download/v0.25.0/pixee-linux-arm64.tar.gz"
      sha256 "3ecf7cf634d3225c840102ea6391b4a0b9a54837aa7a4ae3eb438206562243ae"
    end
  end

  def install
    bin.install "pixee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pixee --version")
  end
end
