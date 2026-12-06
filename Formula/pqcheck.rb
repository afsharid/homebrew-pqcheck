class Pqcheck < Formula
  desc "Checks this computer's protection against harvest-now, decrypt-later attacks"
  homepage "https://github.com/afsharid/pqcheck"
  url "https://github.com/afsharid/pqcheck/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "9d09e0c2b89c4aa5117d9ca11d1315c7caf8462112ce054c4f409fbc741dd1d9"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/pqcheck"
  end

  test do
    assert_match "pqcheck v#{version} (", shell_output("#{bin}/pqcheck version")
  end
end
