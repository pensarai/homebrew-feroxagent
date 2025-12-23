class Feroxagent < Formula
  desc "AI-powered content discovery tool using LLM-generated wordlists"
  homepage "https://github.com/pensarai/feroxagent"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/aarch64-macos-feroxagent.tar.gz"
      sha256 "c264df80d44f0a2696210976b1c96d728fa8ca40fec19aca817c57e6141ebacc"
    else
      url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/x86_64-macos-feroxagent.tar.gz"
      sha256 "e3d4c348ef9585bbeb4f217abfb27ee4db987bb928b51047cbc06bba1eedcaf9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/aarch64-linux-feroxagent.tar.gz"
      sha256 "9ecb5bc2c3ce42bfc43d1486ddcdb33e93d54b17ddba3c5334f5e2f134b38fb9"
    else
      url "https://github.com/pensarai/feroxagent/releases/download/v#{version}/x86_64-linux-feroxagent.tar.gz"
      sha256 "a3b431e76141b804c8186609d6cffbaab7b0559981fdc430a5b0148d5dccde6b"
    end
  end

  def install
    bin.install "feroxagent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/feroxagent --version")
  end
end
