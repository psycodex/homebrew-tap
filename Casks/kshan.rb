cask "kshan" do
  version "1.3.2"
  sha256 "28cb3f4fba3fa74ad4237bcfdcce50b3e76c67f036ef752086c64afcceb1efd3"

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
