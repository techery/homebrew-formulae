class Wicket < Formula
  desc "Run development tools with scoped filesystem and network access on macOS"
  homepage "https://github.com/techery/wicket"
  url "https://github.com/techery/wicket/releases/download/v0.7.0/wicket-0.7.0-macos-universal.tar.gz"
  version "0.7.0"
  sha256 "61ae2215b758083816ce6f4ca30cdebe05d0ea74c203133894935d21b22609c8"
  license "MIT"

  depends_on :macos

  def install
    bin.install "wicket"
  end

  test do
    assert_equal "wicket #{version}", shell_output("#{bin}/wicket --version").strip
    preview = JSON.parse(shell_output("#{bin}/wicket explain --offline --json -- /usr/bin/true"))
    assert_equal "off", preview.fetch("resolved").fetch("runtime_network")
  end
end
