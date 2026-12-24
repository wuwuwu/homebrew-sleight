class SleightMcp < Formula
  desc "Deterministic action layer for macOS agents (MCP server)"
  homepage "https://sleight.sh"
  url "https://sleight.sh/dl/sleight-0.9.2.zip"
  sha256 "bef90e6b2a96e69ef864c62d7957dad03f7b4a171353957e2d16ae4ebae16657"
  license "Apache-2.0"

  livecheck do
    url "https://sleight.sh/appcast.json"
    regex(/"version"\s*:\s*"([^"]+)"/i)
  end

  bottle do
    root_url "https://github.com/wuwuwu/homebrew-sleight/releases/download/sleight-mcp-0.9.2"
    sha256 arm64_tahoe:   "94fda21dad6df81274050d94dbe6a022822265ad889635c0a43fc466c6b78fbe"
    sha256 arm64_sequoia: "26348cba429c95e23788f41007ca8bab82c417c9406cb0e45a66154d6b0bf735"
  end

  depends_on macos: :sonoma # macOS 14+ (bare symbol = this version or newer)

  def install
    # The release zip has a single top-level sleight-<version>/ directory that
    # Homebrew descends into before running install.
    bin.install "sleight-mcp"
    pkgshare.install "strategies"
  end

  def caveats
    <<~EOS
      sleight-mcp needs Accessibility + Automation permissions
      (System Settings > Privacy & Security). Homebrew cannot grant these.

      Add it to your MCP client, e.g. Claude Desktop
      (~/Library/Application Support/Claude/claude_desktop_config.json):
        "sleight": { "command": "#{opt_bin}/sleight-mcp" }

      Strategies are found automatically next to the binary
      (#{opt_pkgshare}/strategies); override with --strategy-dir if needed.

      Upgrade with `brew upgrade` (the built-in auto-updater is for the
      curl-installed ~/.sleight copy, not the Homebrew one).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sleight-mcp --version")
  end
end
