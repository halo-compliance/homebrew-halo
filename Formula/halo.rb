class Halo < Formula
  desc "Halo compliance platform CLI"
  homepage "https://github.com/halo-compliance/cli"
  version "0.69.4"
  license "UNLICENSED"

  on_macos do
    if Hardware::CPU.arm?
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.69.4/halo_darwin_arm64.tar.gz"
      sha256 "8f0d39675e35fc1c989f824f56c8c3b1d8c0e92944803d65dc849bb10a1cf793"
    else
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.69.4/halo_darwin_amd64.tar.gz"
      sha256 "f366e0603ec5a3bbd5a0139ffc748a61d43a60f0030f30c5cd116cc5294e606d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.69.4/halo_linux_arm64.tar.gz"
      sha256 "94f975eb0b3fdab6711c989d2cfb6cb9aedd91dcdd380497ed470904b9c7a83b"
    else
      url "https://halo-compliance-cli-releases.s3.us-east-1.amazonaws.com/0.69.4/halo_linux_amd64.tar.gz"
      sha256 "3beda7ede479846a3e695e8aefbbf27088cd6c91915f6a160ac5f48fdd06ac1d"
    end
  end

  def install
    bin.install "halo"
  end

  test do
    system "#{bin}/halo", "--version"
  end
end
