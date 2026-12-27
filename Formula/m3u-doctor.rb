class M3uDoctor < Formula
  desc "Zero-dependency CLI to validate, clean, probe, and EPG-match M3U/XMLTV playlists"
  homepage "https://github.com/hunchobtw/m3u-doctor"
  url "https://github.com/hunchobtw/m3u-doctor/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "49f3d87f27fa629a37a8e0dd678d5f15bcdd5195277ecbde9045f18289f73ad7"
  license "MIT"
  head "https://github.com/hunchobtw/m3u-doctor.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "bin", "src", "package.json", "LICENSE", "README.md"
    chmod 0755, libexec/"bin/m3u-doctor.mjs"
    bin.install_symlink libexec/"bin/m3u-doctor.mjs" => "m3u-doctor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/m3u-doctor --version")
  end
end
