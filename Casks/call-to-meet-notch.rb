cask "call-to-meet-notch" do
  version "1.54.0"
  sha256 "89d082d12a8d7758d42e65e990fd1e284b28d401429c238c4f92a573848b7a15"

  url "https://ctm-mac.web.app/CallToMeetNotch.zip"
  name "Call to Meet Notch"
  desc "Next call countdown in the notch, paired with Call to Meet for iPhone"
  homepage "https://ctm-mac.web.app/"

  livecheck do
    url "https://ctm-mac.web.app/latest-v2.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Call to Meet Notch.app"

  # Never the container of es.florit.apple.Call-to-Meet.app: that id is the full app's.
  zap trash: [
    "~/Library/Containers/es.florit.apple.Call-to-Meet.notch",
    "~/Library/Group Containers/4VS3ATGBUB.es.florit.apple.Call-to-Meet.notch",
  ]
end
