class Prospero < Formula
  desc "Book tracker for humans and agents"
  homepage "https://prospero.study"
  version "0.2.6"

  on_macos do
    on_arm do
      url "https://downloads.prospero.study/cli/0.2.6/prospero-darwin-arm64.tar.gz"
      sha256 "56e5ad47e9473cfb93eaba960351a708df0c3b1e6d59a81f0425efb7354bdf26"
    end

    on_intel do
      url "https://downloads.prospero.study/cli/0.2.6/prospero-darwin-amd64.tar.gz"
      sha256 "0d7c2e50984fe4cd10d599fb07505962b172317836a8bd7f678b2804efb97e73"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.prospero.study/cli/0.2.6/prospero-linux-arm64.tar.gz"
      sha256 "7aff1ae20fe82bc1593f4af9e1bd18e57a1711a8add43c60aa262a6cd079bbcb"
    end

    on_intel do
      url "https://downloads.prospero.study/cli/0.2.6/prospero-linux-amd64.tar.gz"
      sha256 "4a12c928668218cd3dc749b8747f106475c798bfe882439fda607f1b99ea9e34"
    end
  end

  def install
    bin.install "prospero"
  end

  test do
    ENV.delete("PROSPERO_API_URL")
    assert_match version.to_s, shell_output("#{bin}/prospero --version")
    system bin/"prospero", "config", "set", "api-url", "https://example.com/"
    assert_equal "https://example.com\n", shell_output("#{bin}/prospero config get api-url")
  end
end
