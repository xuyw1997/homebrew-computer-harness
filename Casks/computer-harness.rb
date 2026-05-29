cask "computer-harness" do
  version "0.1.0"
  sha256 "78926f90b0ce7b489176d7d7d4d20052100213dc5c8adcee75527367e3a1a80d"

  url "https://github.com/xuyw1997/computer-use-harness/releases/download/v0.1.0/computer-harness-0.1.0-macos.tar.gz"
  name "Computer Harness"
  desc "Power Mode macOS desktop automation harness for agents"
  homepage "https://github.com/xuyw1997/computer-use-harness"

  depends_on macos: ">= :ventura"
  depends_on formula: "python@3.10"

  app "ComputerHarness.app"
  binary "bin/computer-harness"

  zap trash: [
    "~/Library/Application Support/ComputerHarness",
  ]

  caveats <<~EOS
    Computer Harness is a strong-permission desktop automation tool.

    After installation, run:
      computer-harness setup
      computer-harness doctor

    Then grant Accessibility and Screen Recording to:
      /Applications/ComputerHarness.app

    To install the Codex skill explicitly:
      computer-harness skill install codex
  EOS
end
