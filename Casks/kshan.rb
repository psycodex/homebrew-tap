cask "kshan" do
  version "1.3.1"
  sha256 "f5deda84c6a526fa693b1b9fe1f5efe6c63a72598e9b329d5b4ea0d004ced48a"

  url "https://storage.googleapis.com/kshan-downloads/releases/#{version}/macos/Kshan-#{version}.dmg"
  name "Kshan"
  desc "Background time tracker with a focus quality score"
  homepage "https://kshan.io/"

  livecheck do
    url "https://storage.googleapis.com/kshan-downloads/app-archive.json"
    strategy :json do |json|
      json["items"].select { |item| item["platform"] == "macos" }.map { |item| item["version"] }
    end
  end

  auto_updates true
  depends_on :macos

  app "Kshan.app"

  uninstall quit: "io.kshan"

  zap trash: [
    "~/Library/Application Support/io.kshan",
    "~/Library/Caches/io.kshan",
    "~/Library/HTTPStorages/io.kshan",
    "~/Library/Preferences/group.io.kshan.firebase.plist",
    "~/Library/Preferences/io.kshan.plist",
  ]
end
