From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Sun, 21 Apr 2024 11:33:56 +0000
Message-ID: <304751.c2068011824@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2068011824
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the website doesn't show the aarch64 snap, it does seem to be available. If you do `curl -H "Snap-Device-Series: 16" http://api.snapcraft.io/v2/snaps/info/chromium >> chromium.info` and then search within that for `arm64` we can get the url to download the latest stable arm64 snap (released 2024-04-15):

`https://api.snapcraft.io/api/v1/snaps/download/XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_2822.snap`

The url for amd64 is

`https://api.snapcraft.io/api/v1/snaps/download/XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_2828.snap`
