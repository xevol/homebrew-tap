class Xevol < Formula
  desc "Command-line client for Xevol systems, products, and workflows"
  homepage "https://xevol.com"
  version "0.24.0"
  license "UNLICENSED"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xevol/homebrew-tap/releases/download/v0.24.0/xevol-darwin-arm64.tar.gz"
      sha256 "fa6d1e8d503e2e959140e0d9c5f96aa3980cdea5453f58cc3631ded61d2dcd5c"
    else
      url "https://github.com/xevol/homebrew-tap/releases/download/v0.24.0/xevol-darwin-x64.tar.gz"
      sha256 "3dd2072e33fee5e3cede06a4ef659b8a4b5e371099e4d26338f64ccdd7a9fa79"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xevol/homebrew-tap/releases/download/v0.24.0/xevol-linux-x64.tar.gz"
      sha256 "956a02ba7c50a51f7b2cb12a35c37953a7baf54ac06b36b0894ad09a919fd347"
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
    assert_match "0.24.0", shell_output("#{bin}/xevol --version")
    assert_match "Xevol is a tool", shell_output("#{bin}/xevol --help")
  end
end
