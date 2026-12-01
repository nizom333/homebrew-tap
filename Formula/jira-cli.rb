class JiraCli < Formula
  desc "Small CLI for Jira Data Center: issues, search, time tracking, monthly report"
  homepage "https://github.com/nizom333/jira-cli"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nizom333/jira-cli/releases/download/v0.5.0/jira-cli_0.5.0_darwin_arm64.tar.gz"
      sha256 "96f2bc3aca929f891702d87cc9df33a57c6585d8f113f8fa4c3c6b88971361b3"
    end
    on_intel do
      url "https://github.com/nizom333/jira-cli/releases/download/v0.5.0/jira-cli_0.5.0_darwin_amd64.tar.gz"
      sha256 "d2c9d46c766522c7ca52d5a84aedb8c6a9d700e67e02169edfe1b62b77b0f96d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nizom333/jira-cli/releases/download/v0.5.0/jira-cli_0.5.0_linux_arm64.tar.gz"
      sha256 "1138f2cd6a79468db747aa256cb113d7cd8bec756e1ed1f1e9c3ca25ae91d6c5"
    end
    on_intel do
      url "https://github.com/nizom333/jira-cli/releases/download/v0.5.0/jira-cli_0.5.0_linux_amd64.tar.gz"
      sha256 "61ee1fab0e8895dbc031b11955205cb619a1b34e799de449cf701a7b26ab5f74"
    end
  end

  def install
    bin.install "jira"
    pkgshare.install "SKILL.md"
  end

  def caveats
    <<~EOS
      First run:  jira login

      Claude Code skill (optional):
        mkdir -p ~/.claude/skills/jira && cp #{opt_pkgshare}/SKILL.md ~/.claude/skills/jira/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jira version")
  end
end
