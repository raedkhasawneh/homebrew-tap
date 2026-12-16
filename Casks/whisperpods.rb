cask "whisperpods" do
  version "1.0.0"
  sha256 "9a3905132e10cc42587330783d892060e3438bf81a2c74669e85393c1415c6d4"

  url "https://github.com/raedkhasawneh/whisperpods/releases/download/v#{version}/WhisperPods-#{version}-macos-universal.zip"
  name "WhisperPods"
  desc "Turn AirPods Pro into auto-adaptive whisper-grade dictation headphones on macOS"
  homepage "https://github.com/raedkhasawneh/whisperpods"

  depends_on macos: ">= :sonoma"
  depends_on cask: "blackhole-2ch"

  app "WhisperPods.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/WhisperPods.app"]
  end

  caveats <<~EOS
    1. Open Wispr Flow (or Superwhisper / Zoom) → Microphone → select "BlackHole 2ch".
    2. Keep macOS Control Center → Mic Mode on "Standard" (Voice Isolation OFF).
    3. If BlackHole 2ch just installed and doesn't appear yet, run:
         sudo killall -9 coreaudiod
  EOS
end
