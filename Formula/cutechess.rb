class Cutechess < Formula
  desc "Graphical user interface, CLI, and library for playing chess"
  homepage "https://github.com/cutechess/cutechess"
  url "https://github.com/cutechess/cutechess/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "7adf8e8d867c13acf5273b568a39bf9d0d722d3de0141cea953e624f8839b506"
  license "GPL-3.0-or-later"
  head "https://github.com/cutechess/cutechess.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "qt@5"

  def install
    # Set Qt5 path for CMake to find it
    qt5_prefix = Formula["qt@5"].opt_prefix

    system "cmake", "-S", ".", "-B", "build",
                    "-DWITH_TESTS=OFF",
                    "-DCMAKE_PREFIX_PATH=#{qt5_prefix}",
                    *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  def caveats
    <<~EOS
      cutechess has been installed with both GUI and CLI components:
        - cutechess: graphical user interface
        - cutechess-cli: command-line interface for engine matches

      Example usage:
        cutechess-cli -engine cmd=stockfish -engine cmd=stockfish \\
          -each proto=uci tc=40/60 -rounds 10
    EOS
  end

  test do
    # Test the CLI with help flag
    assert_match "Usage:", shell_output("#{bin}/cutechess-cli -help")
  end
end
