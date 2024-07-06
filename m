From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sat, 06 Jul 2024 16:52:55 +0000
Message-ID: <308097.c2211817879@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2211817879
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The draft derivation of ALVR works but I got that black screen issue, currently trying to figure out why that's happening but so far I don't see any of the Wayland issues on my end (I have a Nvidia RTX 2060 with the 555 drivers)

Edit: Got the black screen issue to go away! I had to do this [fix](https://github.com/alvr-org/ALVR/wiki/Linux-Troubleshooting#steamvr) on SteamVR; add `~/.local/share/Steam/steamapps/common/SteamVR/bin/vrmonitor.sh %command%` to SteamVR's launch settings
