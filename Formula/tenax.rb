class Tenax < Formula
  desc "Command-line for Tenax, Kubernetes database backups and point-in-time restore"
  homepage "https://tenax.run"
  version "0.22.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.3/tenax-darwin-arm64"
      sha256 "a081562f1bc4f0d09122afb3de5a1614b11aa08dd7c2007409d4bc7719e2312e"
    end
    on_intel do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.3/tenax-darwin-amd64"
      sha256 "10dadf8382e405594b30726de2429a3d5098ae121a097779525a48723a044e3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.3/tenax-linux-arm64"
      sha256 "ed8e9cb09fc629660fbd71d9d2de489330991b3f4307b4ee7e417c696551df6a"
    end
    on_intel do
      url "https://github.com/republic-global/tenax-cli/releases/download/v0.22.3/tenax-linux-amd64"
      sha256 "b68f5d3e5a485a561aaf1e2a1911058c731281308762beb657ff8d74c9789c4a"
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
