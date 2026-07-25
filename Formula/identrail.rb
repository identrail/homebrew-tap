class Identrail < Formula
  desc "Open-source machine identity security for AWS and Kubernetes"
  homepage "https://www.identrail.com"
  url "https://github.com/identrail/identrail/releases/download/v1.0.2/identrail-source-v1.0.2.tar.gz"
  sha256 "1dc6fddf3629036cbffd164af5af9dc655c987656a1f8cc6dbedca102079b54c"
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
