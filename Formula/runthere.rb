class Runthere < Formula
  include Language::Python::Virtualenv

  desc "Run heavy commands on another machine you own"
  homepage "https://github.com/ApoorvSaxena0109/runthere"
  url "https://github.com/ApoorvSaxena0109/runthere/releases/download/v0.1.6/runthere-0.1.6.tar.gz"
  sha256 "35fb0cb80fa09029ba93c752cc4a5be199ac28b264f3804b9fbf03abfa7d60ee"
  license "Apache-2.0"
  head "https://github.com/ApoorvSaxena0109/runthere.git", branch: "main"

  # cryptography comes from Homebrew's own formula, so it is not listed as a
  # resource and nothing is compiled here. It brings cffi with it.
  depends_on "cryptography" => :no_linkage
  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    ENV["RUNTHERE_HOME"] = testpath/"home"
    assert_match version.to_s, shell_output("#{bin}/runthere --version") unless build.head?
    assert_match "name: runthere", shell_output("#{bin}/runthere agent show")
    # Creates a certificate with cryptography and a token. Opens no port.
    assert_match(/^rt_/, shell_output("#{bin}/runthere new-token --ip 127.0.0.1"))
  end
end
