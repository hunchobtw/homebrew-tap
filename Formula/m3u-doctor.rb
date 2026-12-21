class M3uDoctor < Formula
  desc "Zero-dependency CLI to validate, clean, probe, and EPG-match M3U/XMLTV playlists"
  homepage "https://github.com/hunchobtw/m3u-doctor"
  url "https://github.com/hunchobtw/m3u-doctor/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "55afcc564f608440aa60c9e382313f7b5c57d9b3dac19344241589efc3ff9d8f"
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
