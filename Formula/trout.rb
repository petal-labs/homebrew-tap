class Trout < Formula
  desc "Agentic-first, zero-GC systems language with formal contracts and deterministic pools"
  homepage "https://github.com/petal-labs/trout"
  version "0.2.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/petal-labs/trout/releases/download/v0.2.0/trout-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "3b7fc8cb197a4de23075b859699199822dd5ad23aca9801a4c9b17a0892f5bb2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/petal-labs/trout/releases/download/v0.2.0/trout-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecf176033db1a5158e4fee5a2a6d96539adb49269323e2c0450d0b648c977877"
    end
  end

  def install
    bin.install "bin/trout"
    lib.install "lib/libtrout_rt.a"
    include.install "include/trout_rt.h"
    (share/"trout/std").install Dir["share/trout/std/*.tr"]
    (share/"trout/skills/trout").install "share/trout/skills/trout/SKILL.md"
  end

  def caveats
    <<~EOS
      Run `trout doctor` to verify your C compiler / ThinLTO toolchain.
      To install the pinned Tier 1 SMT solver (cvc5 1.3.2) into ~/.trout/bin:
        trout setup cvc5
    EOS
  end

  test do
    assert_match "trout 0.2.0", shell_output("#{bin}/trout --version")
    system bin/"trout", "new", "brew_smoke"
    system bin/"trout", "verify", "--manifest", "brew_smoke/trout.toml"
    system bin/"trout", "test", "--manifest", "brew_smoke/trout.toml"
  end
end
