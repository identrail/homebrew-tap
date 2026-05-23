class Identrail < Formula
  desc "Open-source machine identity security for AWS and Kubernetes"
  homepage "https://www.identrail.com"
  url "https://github.com/identrail/identrail/releases/download/v1.0.1/identrail-source-v1.0.1.tar.gz"
  sha256 "efcdf26017e149a52e40687abd40d1a2315a4b0f0aff9e5b0cec4af15a75aa9f"
  license "Apache-2.0"
  head "https://github.com/identrail/identrail.git", branch: "dev"

  depends_on "go" => :build

  def install
    system "go", "build", "-trimpath", "-ldflags", "-s -w", "-o", bin/"identrail", "./cmd/cli"
  end

  test do
    assert_match "Machine identity security scanner", shell_output("#{bin}/identrail --help")
    assert_match "scan [repository]", shell_output("#{bin}/identrail scan --help")
  end
end
