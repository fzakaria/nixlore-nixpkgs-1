From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sun, 07 Jul 2024 00:53:24 +0000
Message-ID: <325074.c2212084466@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2212084466
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW @AndersonTorres I already suggested moving `nixpkgs-update` in-tree, [that was rejected](https://github.com/NixOS/nixpkgs/issues/306721). 

Indeed it is not a good idea. It is just vendoring with extra steps.
And I have argued against vendoring a long time ago:

https://github.com/NixOS/nixpkgs/pull/276569#discussion_r1438297089

Further, nix-update is not limited to Nixpkgs.

> Best we can ask for is that it moves under `nix-community` it seems.

I agree 100%.
They can even be adopted by NixOS, but I believe nix-community is better suited.

> Switching to a better-maintained script (nixpkgs-update -> nix-update) seems like it only has upsides WRT the bot.

nix-update repo also says it is better suited for interactive usage, not for massive updates.
