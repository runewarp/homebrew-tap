class Runewarp < Formula
  desc "Ingress tunneling platform for exposing local services over outbound QUIC"
  homepage "https://runewarp.com"
  license "Apache-2.0"

  head do
    url "https://github.com/runewarp/runewarp.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/runewarp/runewarp/releases/download/v0.3.0/runewarp-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "95bc85c6e852de76f6316cd63527aafefc32d2b1e4ab0c9a9211b17c50e457d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runewarp/runewarp/releases/download/v0.3.0/runewarp-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21fb399db62bb0697ac728e558ac527d33bf02d5f9b13854c242c5af883c131e"
    end

    on_intel do
      url "https://github.com/runewarp/runewarp/releases/download/v0.3.0/runewarp-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f47de9d9cc42472e9113a49ce893df45b30f60a67a63fff5fbdfcf1b25e5abbb"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "runewarp"
    end
  end

  service do
    run macos: [opt_bin/"runewarp", "run"]
    keep_alive true
    stop_timeout 90
    log_path var/"log/runewarp.log"
    error_log_path var/"log/runewarp.log"
  end

  test do
    assert_match(/\Arunewarp \d+\.\d+\.\d+/, shell_output("#{bin}/runewarp --version"))
  end
end
