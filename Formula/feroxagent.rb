class Feroxagent < Formula
    desc "AI-powered content discovery tool using LLM-generated wordlists"
    homepage "https://github.com/pensarai/feroxagent"
    version "0.1.1"
    license "MIT"

    on_macos do
      if Hardware::CPU.arm?
        url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/aarch64-macos-feroxagent.tar.gz"
        sha256 "PLACEHOLDER_AARCH64_MACOS"
      else
        url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/x86_64-macos-feroxagent.tar.gz"
        sha256 "PLACEHOLDER_X86_64_MACOS"
      end
    end

    on_linux do
      if Hardware::CPU.arm?
        url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/aarch64-linux-feroxagent.tar.gz"
        sha256 "PLACEHOLDER_AARCH64_LINUX"
      else
        url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/x86_64-linux-feroxagent.tar.gz"
        sha256 "PLACEHOLDER_X86_64_LINUX"
      end
    end

    def install
      bin.install "feroxagent"
    end

    test do
      assert_match version.to_s, shell_output("#{bin}/feroxagent --version")
    end
  end
