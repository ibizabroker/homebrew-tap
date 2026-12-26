class Pitwall < Formula
  desc "Watch programs, memory, heat and ports, and stop what you do not need"
  homepage "https://ibizabroker.github.io/pitwall/"
  url "https://github.com/ibizabroker/pitwall/releases/download/v0.1.0/pitwall-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "01bfd916c18b5285fd686cf39ab1c7908004a77eadc1641ff418d64d9ebe7cf4"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/ibizabroker/pitwall/releases/download/v0.1.0/pitwall-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f2c35ce1478ba63a4fa9b1bda3f1e7f9d7018d5876106054a47d2103e716ab3"
    end
    on_arm do
      url "https://github.com/ibizabroker/pitwall/releases/download/v0.1.0/pitwall-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43b8f3c39607e0f3f05babdbc6f310a5931d98a57030138424ce68b091337429"
    end
  end

  def install
    bin.install "pitwall"
    doc.install "THIRD_PARTY.md", "THIRD_PARTY_LICENCES.txt"
  end

  test do
    assert_equal "pitwall #{version}", shell_output("#{bin}/pitwall --version").chomp
    assert_match '"schema":1', shell_output("#{bin}/pitwall --json --no-daemon")
  end
end
