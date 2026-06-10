class Notunnel < Formula
  desc "Webhook debugging CLI"
  homepage "https://notunnel.sh"
  version ".0.1.1"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/notunnel-sh/notunnel-releases/releases/download/v.0.1.1/notunnel_v.0.1.1_darwin-arm64.tar.gz"
      sha256 "bdce6f1005948e402ac01bf99304d8df9348bdb80b788a215a25f2e3515f235b"
    elsif Hardware::CPU.intel?
      url "https://github.com/notunnel-sh/notunnel-releases/releases/download/v.0.1.1/notunnel_v.0.1.1_darwin-amd64.tar.gz"
      sha256 "fb83fd0afe86ccf5c1309edf0672d8d926afa500514c6d35f67c6c10fb81d463"
    end
  end

  def install
    bin.install "notunnel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notunnel --version")
  end
end
