# frozen_string_literal: true

# Rendered by scripts/packaging/render.ts from a release's SHA256SUMS
# (v1.6 spec §3.2, Task 6) — do not hand-edit the urls or hashes.
# Lives at Formula/babelgate.rb in the dorrabbkhan/homebrew-babelgate
# tap (D3). Installs avoid the unsigned-binary Gatekeeper prompt (D2).
class Babelgate < Formula
  desc "Proxy that translates between LLM API formats — run Claude Code, Codex or Gemini CLI on any model"
  homepage "https://github.com/dorrabbkhan/babelgate"
  version "1.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0/babelgate-1.6.0-darwin-arm64.tar.gz"
      sha256 "9708fcaa79be5c61a67b50beb7f7346a45aad003a1d3d2706cf36fadb50703e7"
    end
    on_intel do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0/babelgate-1.6.0-darwin-x64.tar.gz"
      sha256 "3179d40173395a7707d535721f3344d737e99bd01c81f7abdeffd1344d0b2205"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0/babelgate-1.6.0-linux-x64.tar.gz"
      sha256 "1e81a1a50e079f71baa73bc42d229a3d9c7a27f692469c0eb91ddd115e815ff6"
    end
    on_arm do
      url "https://github.com/dorrabbkhan/babelgate/releases/download/v1.6.0/babelgate-1.6.0-linux-arm64.tar.gz"
      sha256 "ca741a7ca408a58a3ae06cef7e3028daa13e49bd2124d14188683507778498ea"
    end
  end

  def install
    bin.install "babelgate"
  end

  test do
    assert_equal "babelgate #{version}", shell_output("#{bin}/babelgate --version").strip
  end
end
