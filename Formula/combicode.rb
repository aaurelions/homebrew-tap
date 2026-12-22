class Combicode < Formula
  desc "Pack a codebase into one LLM-friendly file with a code map and line references"
  homepage "https://github.com/aaurelions/combicode"
  version "4.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aaurelions/combicode/releases/download/v4.1.1/combicode-x86_64-apple-darwin.tar.gz"
      sha256 "f2205832abde2d1bbd5b2592bba08a92da7b75a413b2caaa7d38ab4ce9381211"
    end
    on_arm do
      url "https://github.com/aaurelions/combicode/releases/download/v4.1.1/combicode-aarch64-apple-darwin.tar.gz"
      sha256 "3067b75c7f4887fb420b4b44f6d22512b41a4a0f43df6104b2478ea0ad950894"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aaurelions/combicode/releases/download/v4.1.1/combicode-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a761a4f9ab82bea2235d850b71164798cc6acb6ac4507ad6029851e15bfb498c"
    end
    on_arm do
      url "https://github.com/aaurelions/combicode/releases/download/v4.1.1/combicode-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f923c60cae7b71d8bde616417ffaad679941de83661b028edd6ee129a6c102e"
    end
  end

  def install
    bin.install "combicode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/combicode --version")
  end
end
