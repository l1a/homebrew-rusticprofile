# THIS IS A TEMPLATE. The VERSION and SHA256 sentinels are filled in by `just brew-publish`
# (through scripts/render_packaging.py) when pushing to the tap. Do not replace them here;
# `just brew-check` fails if either sentinel is gone.
# Do not write at-sign sentinel names in comments: render substitutes them and
# brew audit --strict rejects any line longer than 118 characters.
class Rusticprofile < Formula
  desc "Local, per-machine scheduler and orchestrator for rustic backups"
  homepage "https://github.com/l1a/rusticprofile"
  url "https://github.com/l1a/rusticprofile/archive/refs/tags/v0.2.69.tar.gz"
  sha256 "ea80c3b494003c515ec7935377dd520140baa1e20d488139aa7a872d378857de"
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
