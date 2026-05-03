class LaptopGuardian < Formula
  desc "Anti-theft protection — locks your laptop when Bluetooth is lost, USB unplugged, or power yanked"
  homepage "https://github.com/stef41/laptop-guardian"
  url "https://github.com/stef41/laptop-guardian/archive/refs/tags/v2.1.0.tar.gz"
  version "2.1.0"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources

    # Create a simple launcher
    (bin/"laptop-guardian").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/bin/laptop-guardian" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Run `laptop-guardian` to start.
      A shield icon will appear in your menu bar.
      Right-click it to configure and arm.
    EOS
  end

  test do
    assert_match "laptop-guardian", shell_output("#{bin}/laptop-guardian --help 2>&1", 1)
  end
end
