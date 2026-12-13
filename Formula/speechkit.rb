class Speechkit < Formula
  desc "Transcribe audio files and export text, JSON, and subtitles"
  homepage "https://github.com/SENTINELITE/speechkit-cli"
  url "https://github.com/SENTINELITE/speechkit-cli/releases/download/1.1.0/speechkit-1.1.0-macos-arm64.tar.gz"
  version "1.1.0"
  sha256 "2badf1d82767b19f05502fcc89797724ab7e76cd38b4ef7bbb984b33f25f7c9e"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "speechkit"
    doc.install Dir["share/doc/speechkit/*"]
  end

  test do
    assert_equal "1.1.0", shell_output("#{bin}/speechkit --version").strip
  end
end
