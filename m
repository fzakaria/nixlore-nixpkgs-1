From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Mon, 09 Jun 2025 08:32:11 +0000
Message-ID: <389211.c2955071650@nixpkgs.nixlore.dev>
In-Reply-To: <389211@nixpkgs.nixlore.dev>
References: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211#issuecomment-2955071650
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm building this config with the lkl update now applied here https://github.com/pillowtrucker/computer-nixos/blob/master/configuration.nix#L341 The build with the flake.lock from that repo fails without the new lkl. I don't think the deps are dubious, they're just not transparent.

Finally got around to testing, neither `github:pillowtrucker/computer-nixos/8e2e7eabf3643226904ac008ade1e37762738cc7#nixosConfigurations.JustinMohnsIPod.config.system.build.toplevel` (post-upgrade config) nor `github:pillowtrucker/computer-nixos/8d12375c2559bdb05f8300d81419d1e302c19a8d#nixosConfigurations.JustinMohnsIPod.config.system.build.toplevel` (pre-upgrade config) fail to build for me.

However, the number of packages that needed to be rebuilt between those appears to be considerable, so (while not a blocker for this PR) I'll try to look into that.
