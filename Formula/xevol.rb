class Xevol < Formula
  desc "Command-line client for Xevol systems, products, and workflows"
  homepage "https://xevol.com"
  version "0.22.2"
  license "UNLICENSED"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xevol/homebrew-tap/releases/download/v0.22.2/xevol-darwin-arm64.tar.gz"
      sha256 "ed831539a23ff7850b5d57fa106e1a32264152e2c3e5ad14fc792050beac72ea"
    else
      url "https://github.com/xevol/homebrew-tap/releases/download/v0.22.2/xevol-darwin-x64.tar.gz"
      sha256 "039adeae242b1cb498858ef1b2c070299bfcbb6eae597994f0aa610eb5e2594e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xevol/homebrew-tap/releases/download/v0.22.2/xevol-linux-x64.tar.gz"
      sha256 "a391d813a84485f33424ea612f708196ebf9c3d5c0d3fd05fbc22b7f794ab795"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "xevol-darwin-arm64" => "xevol"
      else
        bin.install "xevol-darwin-x64" => "xevol"
      end
    else
      bin.install "xevol-linux-x64" => "xevol"
    end
    bin.install_symlink "xevol" => "xvl"
  end

  test do
    assert_match "0.22.2", shell_output("#{bin}/xevol --version")
    assert_match "Xevol is a tool", shell_output("#{bin}/xevol --help")
  end
end
