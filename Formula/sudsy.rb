class Sudsy < Formula
  desc "Keep encrypted environment secrets alongside your code"
  homepage "https://github.com/monotropiclabs/sudsy"
  url "https://github.com/monotropiclabs/sudsy/releases/download/v0.2.1/sudsy"
  version "0.2.1"
  sha256 "d4e9edf915e194181ff7ee60f3eca433eb6e6ec1b0d913030baa087134cfac0b"
  license "MIT"

  depends_on "age"
  depends_on "sops"

  def install
    bin.install "sudsy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sudsy version")
  end
end
