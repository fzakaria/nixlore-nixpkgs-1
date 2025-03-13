From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam`: Steam doesn't work with gamemode
Date: Thu, 13 Mar 2025 03:50:11 +0000
Message-ID: <389142.c2719776539@nixpkgs.nixlore.dev>
In-Reply-To: <389142@nixpkgs.nixlore.dev>
References: <389142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389142#issuecomment-2719776539
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am generally against anything that nudges people to use gamemode, as most configurations should never need it.

Any time-sensitive game would benefit from it and get more consistent frame times and latency.


Having `programs.steam.gamemode.enable` as an option would at least make it discoverable, although I do think that if both steam and gamemode are enabled, then not adding this by default is just a disservice.

Maybe make `programs.steam.gamemode.enable` default to `programs.steam.enable && programs.gamemode.enable`, so people can disable it if they know they don't need it (and somehow decided to install gamemode anyways).
