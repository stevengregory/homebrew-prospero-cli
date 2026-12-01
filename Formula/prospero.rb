class Prospero < Formula
  desc "Book tracker for humans and agents"
  homepage "https://prospero.study"
  version "0.2.5"

  on_macos do
    on_arm do
      url "https://downloads.prospero.study/cli/0.2.5/prospero-darwin-arm64.tar.gz"
      sha256 "8b098c8c4854717c1b51eb76a9ec47289b71a37cffcdc7ec0e01b30921aa01c0"
    end

    on_intel do
      url "https://downloads.prospero.study/cli/0.2.5/prospero-darwin-amd64.tar.gz"
      sha256 "f1bdc951460f609ebaacb0d858774fe728df51c946686c256a3135e1ba8267e1"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.prospero.study/cli/0.2.5/prospero-linux-arm64.tar.gz"
      sha256 "4676d17754571a24329cd4c316f8c07afd8a0036a453f2d9b6ee7786bf88c941"
    end

    on_intel do
      url "https://downloads.prospero.study/cli/0.2.5/prospero-linux-amd64.tar.gz"
      sha256 "6c79944043ddb74273cacea6bfe14f6f104147353e23af06137438ba365cae26"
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
