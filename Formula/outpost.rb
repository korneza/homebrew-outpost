class Outpost < Formula
  desc "MCP proxy for agent reliability and security visibility"
  homepage "https://github.com/korneza/outpost"
  version "0.9.0-alpha"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/korneza/outpost/releases/download/v0.9.0-alpha/outpost_0.9.0-alpha_darwin_arm64.tar.gz"
      sha256 "0707c5126ac8d045ed31da16223dd9d17aacf010cdaf31dafd5f257bca30b675"
    end
    on_intel do
      url "https://github.com/korneza/outpost/releases/download/v0.9.0-alpha/outpost_0.9.0-alpha_darwin_amd64.tar.gz"
      sha256 "ef6846e87eb985a9869b4cb5ecfbed9d4bba4ae0b56308a3a53ee3c2c1e36d8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korneza/outpost/releases/download/v0.9.0-alpha/outpost_0.9.0-alpha_linux_arm64.tar.gz"
      sha256 "9306ff4b6259b8d7f7e60ae1fafbc5fb37c1b952fbc904fd714575d3de507bb3"
    end
    on_intel do
      url "https://github.com/korneza/outpost/releases/download/v0.9.0-alpha/outpost_0.9.0-alpha_linux_amd64.tar.gz"
      sha256 "c8d4c3430a70ebcbb071086169c12c827d5b2dd34fd540c32cb420b00f93ef25"
    end
  end

  def install
    bin.install "outpost"
  end

  test do
    assert_match "outpost", shell_output("#{bin}/outpost version")
  end
end
