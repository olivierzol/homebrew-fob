# Homebrew formula for kexcheck: installs the ready-made program of each release.
#
#   brew install olivierzol/fob/kexcheck
#
# On each release, change the version in the four addresses and the four `sha256`
# (from the release's SHA256SUMS file).
class Kexcheck < Formula
  desc "Check SSH, TLS and IPsec servers for post-quantum key exchange"
  homepage "https://github.com/olivierzol/kexcheck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/olivierzol/kexcheck/releases/download/v0.3.0/kexcheck-macos-arm64.tar.gz"
      sha256 "d55981508ad452e9e68bc3a234ab4c3486bb05766a47ecd90a54a0cf4c284f03"
    end
    on_intel do
      url "https://github.com/olivierzol/kexcheck/releases/download/v0.3.0/kexcheck-macos-x86_64.tar.gz"
      sha256 "6d223fb867bdc4b26fcace9894a1488b2ab63c35c28a7c0e863090cc44386605"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/olivierzol/kexcheck/releases/download/v0.3.0/kexcheck-linux-arm64.tar.gz"
      sha256 "80618a2ca68e913d952195897752f5500c27bdea055801eb18f74dfa6c8efca6"
    end
    on_intel do
      url "https://github.com/olivierzol/kexcheck/releases/download/v0.3.0/kexcheck-linux-x86_64.tar.gz"
      sha256 "f0f8d999a89cf1ef948cb47ac6f241f7903e45b68c3b6e5536a2eee45747f8aa"
    end
  end

  def install
    bin.install "kexcheck"
    doc.install "THIRD-PARTY-LICENSES.txt", "RUST-LICENSES.html"
  end

  test do
    # Nothing listens on this port: a scan error, exit status 2.
    output = shell_output("#{bin}/kexcheck ssh://127.0.0.1:#{free_port} 2>&1", 2)
    assert_match "connection refused", output
  end
end
