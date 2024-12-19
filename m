From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76: 1.0.16 -> 1.0.17
Date: Thu, 19 Dec 2024 16:51:46 +0000
Message-ID: <365787.c2555064984@nixpkgs.nixlore.dev>
In-Reply-To: <365787@nixpkgs.nixlore.dev>
References: <365787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365787#issuecomment-2555064984
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nickgerace this install is not using flakes, how have you been adding or testing PRs like this? [src](https://github.com/NixOS/nixpkgs/pull/365787#issuecomment-2554479416)

@ahoneybun I use a [flake](https://github.com/nickgerace/dotfiles/blob/1006308b13db3d18a2009b431722b682f5e2c41c/flake.nix#L9-L20) to drive my NixOS configuration and for the packages installed.
