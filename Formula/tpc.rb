class Tpc < Formula
  desc "CLI tool for managing predefined tmux pane layouts"
  homepage "https://github.com/denesbeck/tmux-pane-controller"
  url "https://github.com/denesbeck/tmux-pane-controller/archive/refs/tags/1.0.0.tar.gz"
  sha256 "adcd25068f195455d220517968c53b3d345d166fd5366478490543ce8aeec3a0"
  version "1.0.0"
  license "MIT"

  depends_on "yq"
  depends_on "b3sum" => :recommended

  def install
    libexec.install "bin"
    libexec.install "lib"
    libexec.install "templates"

    (bin/"tpc").write_env_script libexec/"bin/tpc", PATH: "#{Formula["yq"].opt_bin}:#{HOMEBREW_PREFIX}/bin:$PATH"
  end

  test do
    assert_match "tpc - tmux pane controller", shell_output("#{bin}/tpc 2>&1", 1)
  end
end
