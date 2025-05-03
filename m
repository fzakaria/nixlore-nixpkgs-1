From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 03 May 2025 01:56:31 +0000
Message-ID: <287923.c2848359889@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2848359889
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first applied the settings from the qBittorrent GUI and copied them over from ini config file to nix config. Then I had to find some more settings and ended up reading qBittorrent source code. The lack of documentation on the settings from the qBittorrent side is a real problem for the UX of this design. It is usable - but you have to jump through the hoops.
