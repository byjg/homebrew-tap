class StaticHttpserver < Formula
  desc "Minimal HTTP/HTTPS server for static files with SPA support"
  homepage "https://github.com/byjg/docker-static-httpserver"
  url "https://github.com/byjg/docker-static-httpserver/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "92e920781604abe5843b9fc70359d69cfe855f1216353fe7125240bdff67dec7"
  license "MIT"
  head "https://github.com/byjg/docker-static-httpserver.git", branch: "master"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    assert_match "static-httpserver #{version}", shell_output("#{bin}/static-httpserver --version")
  end
end
