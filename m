From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Thu, 17 Jul 2025 21:49:24 +0000
Message-ID: <420888.c3085631749@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3085631749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mainline U-Boot is still missing 14 commits,

Hm I see, these were added very recently after the release and I'm assuming these will be upstreamed as well in the next uboot release in October (or be a new tagged release of asahi-uboot when Fedora Asahi Remix 43 releases). The asahi-uboot releases can still be tracked in nixos-apple-silicon. I disagree that this would cause confusion because it's pretty clear that it's upstream uboot and not the asahi fork. I think it would be a good idea to give people tools to create and hack on their own apple silicon modules by upstreaming as much as we can to nixpkgs.

Either way, that shouldn't affect the decision to upstream m1n1 since it's not a forked project like uboot. This isn't a PR to remove m1n1 from `github:nix-community/nixos-apple-silicon` but to upstream a common, good enough m1n1 package for nixpkgs.
