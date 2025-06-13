From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 13 Jun 2025 06:45:26 +0000
Message-ID: <309327.c2969257752@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2969257752
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 309327`


Not sure why there's no build logs here, but the packages work fine. Currently, loenn and miniinstaller work just fine with no additional tweaks, but we should maybe look into providing a default "known-good" fhs environment for olympus users, maybe through a NixOS module(which could also detect use of `steam`(through `programs.steam.enable`) and use `steam-run` as the launch environment instead)

However, as a fully-free system, this looks good for now. So sorry about the long wait on my review, I've been burned out. Thank you so much for the PR, and I do hope you continue to contribute to nixpkgs, this is good work!
