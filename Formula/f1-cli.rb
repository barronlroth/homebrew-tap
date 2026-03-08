class F1Cli < Formula
  desc "CLI for OpenF1 API — Formula 1 telemetry, timing, and session data"
  homepage "https://github.com/barronlroth/f1-cli"
  url "https://github.com/barronlroth/f1-cli.git",
      tag:      "v0.1.0",
      revision: "1a1fcc7d5c0109042dd94530640190d2b9c01874"
  license "MIT"
  head "https://github.com/barronlroth/f1-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/f1"
    bin.install_symlink bin/"f1-cli" => "f1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/f1 --version")
  end
end
