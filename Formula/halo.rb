class Halo < Formula
  desc "Halo compliance platform CLI"
  homepage "https://github.com/halo-compliance/cli"
  version "0.70.0"
  license "UNLICENSED"

  on_macos do
    if Hardware::CPU.arm?
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.70.0/halo_darwin_arm64.tar.gz"
      sha256 "8267b95ffcb34a4bcfbabb08cef7f3b12f09732fd55149bb83c92b2d2e195ce4"
    else
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.70.0/halo_darwin_amd64.tar.gz"
      sha256 "176203d52abfd631c578f6033d589a2ec7bebeda643e27c9bc4f9ead31a9dcca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.70.0/halo_linux_arm64.tar.gz"
      sha256 "756c4d4b064b0c66c768f8277d03421e98a3b2441fe94928c257cef1895b52fa"
    else
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.70.0/halo_linux_amd64.tar.gz"
      sha256 "72803b2d2fe244276511a2d6b1186a95dd42541cf46444b8a6b455ba56ea3d93"
    end
  end

  def install
    bin.install "halo"
  end

  test do
    system "#{bin}/halo", "--version"
  end
end
