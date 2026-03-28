class CcDmStream < Formula
  desc "Live streaming TUI for the cc-dm coordination bus"
  homepage "https://github.com/Akram012388/cc-dm-stream"
  license "MIT"
  version "0.1.9-pre"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Akram012388/cc-dm-stream/releases/download/v#{version}/cc-dm-stream-aarch64-apple-darwin"
      sha256 "b18d36020e6ad83151f8f17e6e275e962925baf7824991959e007424b0051709"
    else
      url "https://github.com/Akram012388/cc-dm-stream/releases/download/v#{version}/cc-dm-stream-x86_64-apple-darwin"
      sha256 "1c10b21a392c7913df681e9739479972ae119726bc8689efe641b8a5e34d5e6a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Akram012388/cc-dm-stream/releases/download/v#{version}/cc-dm-stream-aarch64-unknown-linux-gnu"
      sha256 "c98ba6009debac2dfd0ff22cf91a26e50028d072d5bc2ebb3c12f0598a10591f"
    else
      url "https://github.com/Akram012388/cc-dm-stream/releases/download/v#{version}/cc-dm-stream-x86_64-unknown-linux-gnu"
      sha256 "fa80a61a059800a808e41ec7a08e04e3e9412b188a77ce90f6202564dc7f40b7"
    end
  end

  def install
    binary_name = Dir.glob("cc-dm-stream-*").first || "cc-dm-stream"
    bin.install binary_name => "cc-dm-stream"
  end

  test do
    system "#{bin}/cc-dm-stream", "--version"
  end
end
