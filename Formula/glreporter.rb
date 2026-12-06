# typed: false
# frozen_string_literal: true

class Glreporter < Formula
  desc "CLI tool to inventory management of GitLab groups and projects"
  homepage "https://github.com/agrechin/glreporter"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/agrechin/glreporter/releases/download/v0.5.0/glreporter_0.5.0_darwin_x86_64.tar.gz"
      sha256 "e52377ac4ee247ee0e1b529e7be74e47d7199240c24375f65e1297e388336c54"

      def install
        bin.install "glreporter"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/agrechin/glreporter/releases/download/v0.5.0/glreporter_0.5.0_darwin_arm64.tar.gz"
      sha256 "3060252f46a6930a07746629aa0f528ee408944f84affcd40c97c5a6ea68126c"

      def install
        bin.install "glreporter"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/agrechin/glreporter/releases/download/v0.5.0/glreporter_0.5.0_linux_x86_64.tar.gz"
      sha256 "a73883d88d1fde3ec7ca2df97727cdac41d0f076538ff4f49f3c21925a6aaeb3"

      def install
        bin.install "glreporter"
      end
    end
  end

  test do
    system bin/"glreporter", "-v"
  end
end
