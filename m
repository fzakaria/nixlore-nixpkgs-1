From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion blocking upgrade on boot.swraid.mdadmConf setting to config value.
Date: Mon, 15 Jan 2024 13:54:13 +0000
Message-ID: <264669.c1892220371@nixpkgs.nixlore.dev>
In-Reply-To: <264669@nixpkgs.nixlore.dev>
References: <264669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264669#issuecomment-1892220371
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, the user likely had that (as did I) because of guides like https://github.com/nix-community/nixos-install-scripts/blob/master/hosters/hetzner-dedicated/hetzner-dedicated-wipe-and-install-nixos.sh#L244 that do that sort of reference.

This issue was helpful at finding the recursion, as I was not getting clues about it being the `mdadmConf`
