From: "Lowdude" <Lowdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Mon, 15 Jan 2024 12:28:43 +0000
Message-ID: <281102.c1892085383@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-1892085383
X-GitHub-Login: Lowdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am likely encountering the same issue, WiFi appears to be connecting as usual, but I cannot reach any websites and pinging an IP returns `ping: sendmsg: Operation not permitted`. I can, however, connect to Mullvad using `mullvad connect` and access websites etc. that way. Unfortunately cache.nixos.org cannot be reached at all, so I can't rebuild the system and simply stopping the mullvad-daemon service has not helped, so for now I am still stuck with a broken system.
