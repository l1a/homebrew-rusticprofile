# THIS IS A TEMPLATE. `0.2.64` and `dcd25f0b12f0d33152418d90e199af579b7f0363620263c1aee58d2a41040170` are filled in by `just brew-publish`
# (through scripts/render_packaging.py) when pushing to the tap. Do not replace them here;
# `just brew-check` fails if either sentinel is gone.
class Rusticprofile < Formula
  desc "Local, per-machine scheduler and orchestrator for rustic backups"
  homepage "https://github.com/l1a/rusticprofile"
  url "https://github.com/l1a/rusticprofile/archive/refs/tags/v0.2.64.tar.gz"
  sha256 "dcd25f0b12f0d33152418d90e199af579b7f0363620263c1aee58d2a41040170"
  license "GPL-3.0-or-later"
  head "https://github.com/l1a/rusticprofile.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args

    man1.install "docs/rusticprofile.1"

    generate_completions_from_executable(
      bin/"rusticprofile",
      shell_parameter_format: "--completions=",
    )
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rusticprofile --version")
  end
end
