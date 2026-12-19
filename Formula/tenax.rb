class Tenax < Formula
  desc "Command-line for Tenax, Kubernetes database backups and point-in-time restore"
  homepage "https://tenax.run"
  version "0.22.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.4/tenax-darwin-arm64"
      sha256 "6bb5fae66a31cfd425927adc79a8c1fb1264090231d13fa819e1dbfcabd69cbc"
    end
    on_intel do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.4/tenax-darwin-amd64"
      sha256 "351223edbe77ac7d6aa6d3178b55aa164234fa094707c48c1d8e3a341baf776f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.4/tenax-linux-arm64"
      sha256 "b51899f930c8e11a61c4416b59b855b05899027bcc37bb6f59cf98a35e598002"
    end
    on_intel do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.4/tenax-linux-amd64"
      sha256 "ef45c516ed701ef2b46cdfb4a6f8fbe80b39c25b8657399b694f9bd0abc6cc2f"
    end
  end

  def install
    binary = Dir["tenax-*"].first
    chmod 0755, binary
    bin.install binary => "tenax"
    generate_completions_from_executable(bin/"tenax", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/tenax version")
  end
end
