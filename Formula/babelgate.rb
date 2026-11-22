# frozen_string_literal: true

# Rendered by scripts/packaging/render.ts from a release's SHA256SUMS
# (v1.6 spec §3.2, Task 6) — do not hand-edit the urls or hashes.
# Lives at Formula/babelgate.rb in the dorrabbkhan/homebrew-babelgate
# tap (D3). Installs avoid the unsigned-binary Gatekeeper prompt (D2).
class Babelgate < Formula
  desc "Proxy that translates between LLM API formats — run Claude Code, Codex or Gemini CLI on any model"
  homepage "https://github.com/dorrabbkhan/babelgate"
  version "1.6.0-rc.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0-rc.1/babelgate-1.6.0-rc.1-darwin-arm64.tar.gz"
      sha256 "a6502e79b013b338c2f6a1b94d1cfed49e14bd9fcbbfcd31c080863c5a0b1c4f"
    end
    on_intel do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0-rc.1/babelgate-1.6.0-rc.1-darwin-x64.tar.gz"
      sha256 "bddfb7af462b6690393f1753849254a835095b42cbe48ddde6c512bf558af33b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0-rc.1/babelgate-1.6.0-rc.1-linux-x64.tar.gz"
      sha256 "74c4c9e1f7b488c9fafe50bc177586c45db7bc873563eaaf28fcd52bde4d96c1"
    end
    on_arm do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0-rc.1/babelgate-1.6.0-rc.1-linux-arm64.tar.gz"
      sha256 "b9978acbc6cb231fb629934617e09b0de124d771d4b7a04dbe4530786aecb763"
    end
  end

  def install
    bin.install "babelgate"
  end

  test do
    assert_equal "babelgate #{version}", shell_output("#{bin}/babelgate --version").strip
  end
end
