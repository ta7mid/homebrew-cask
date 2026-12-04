cask "antigravity-ide" do
  arch arm: "arm", intel: "x64"
  livecheck_arch = on_arch_conditional arm: "-arm64", intel: on_system_conditional(linux: "-x64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "2.9.0,4671306730438656"
<<<<<<< Updated upstream
  sha256 arm:   "0ebb9f7976d2c62aa950f20032fbc9dec241f325d6fe3a9a8614e1c787bbe12d",
         intel: "3a8db7e2c1f1c951604d14c965d6eb8194dccd3a3f0a116ab03df64f90356de5"
=======
  sha256 arm:          "54da991c03bbe6b9722acb90f78dbbe6c46c8f784e2a2730d79b1e9ee99967dc",
         intel:        "3be3a94ba3fa55d6ab50d6bdc75b89c18f9d0a8241eb6957608ef0707051dce0",
         arm64_linux:  "3a926e31e5bcdb46f9d0dace37d9ba48243427d48518b7ea779d6b875962de0a",
         x86_64_linux: "f0193df2558e35ff98fafe829a5c318a1ae0957942343597eb9f97098e276b23"
>>>>>>> Stashed changes

  on_macos do
    auto_updates true
    depends_on macos: :monterey

    app "Antigravity IDE.app"
    binary "#{appdir}/Antigravity IDE.app/Contents/Resources/app/bin/antigravity-ide", target: "agy-ide"
    binary "#{appdir}/Antigravity IDE.app/Contents/Resources/app/bin/antigravity-ide"

    uninstall quit: "com.google.antigravity-ide"

    zap trash: [
      "~/.antigravity-ide",
      "~/.antigravity-ide-server",
      "~/.gemini/antigravity-ide",
      "~/Library/Application Support/Antigravity IDE",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.google.antigravity-ide.sfl*",
      "~/Library/Caches/com.google.antigravity-ide",
      "~/Library/Caches/com.google.antigravity-ide.ShipIt",
      "~/Library/HTTPStorages/com.google.antigravity-ide",
      "~/Library/Preferences/com.google.antigravity-ide.plist",
      "~/Library/Saved Application State/com.google.antigravity-ide.savedState",
    ]
  end
  on_linux do
    binary "Antigravity IDE/bin/antigravity-ide", target: "agy-ide"
    binary "Antigravity IDE/bin/antigravity-ide"

    zap trash: [
          "~/.antigravity-ide",
          "~/.antigravity-ide-server",
          "~/.cache/antigravity",
          "~/.config/Antigravity IDE",
          "~/.gemini/antigravity-ide",
          "~/.gemini/bin/agy",
          "~/.gemini/bin/agy.version.json",
          "~/.gemini/logs/install.log",
        ],
        rmdir: [
          "~/.gemini/bin",
          "~/.gemini/logs",
        ]
  end

  url "https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/#{version.csv.first}-#{version.csv.second}/#{os}-#{arch}/Antigravity%20IDE.#{url_end}"
  name "Google Antigravity IDE"
  desc "AI Coding Agent IDE"
  homepage "https://antigravity.google/product/antigravity-ide"

  livecheck do
    url "https://antigravity-ide-auto-updater-974169037036.us-central1.run.app/api/update/#{os}#{livecheck_arch}/stable/latest"
    regex(%r{/stable/([^/]+)/}i)
    strategy :json do |json, regex|
      match = json["url"]&.match(regex)
      next if match.blank?

      match[1]&.tr("-", ",").to_s
    end
  end
end
