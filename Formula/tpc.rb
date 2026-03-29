class Tpc < Formula
  desc "CLI tool for managing predefined tmux pane layouts"
  homepage "https://github.com/denesbeck/tmux-pane-controller"
  url "https://github.com/denesbeck/tmux-pane-controller/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "91c693f6307748b0f04f71a99791affe59cd3303444e105ace6e949af5c6c936"
  version "1.0.0"
  license "MIT"

  depends_on "yq"
  depends_on "b3sum" => :recommended

  def install
    libexec.install "bin"
    libexec.install "lib"
    libexec.install "templates"

    (bin/"tpc").write_env_script libexec/"bin/tpc", PATH: "#{Formula["yq"].opt_bin}:#{HOMEBREW_PREFIX}/bin:/snap/bin:/home/runner/.local/bin:/opt/pipx_bin:/home/runner/.cargo/bin:/home/runner/.config/composer/vendor/bin:/usr/local/.ghcup/bin:/home/runner/.dotnet/tools:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin"
  end

  test do
    assert_match "tpc - tmux pane controller", shell_output("#{bin}/tpc 2>&1", 1)
  end
end
