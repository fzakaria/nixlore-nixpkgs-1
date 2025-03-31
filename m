From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.1.1 -> 1.1.2
Date: Mon, 31 Mar 2025 19:40:13 +0000
Message-ID: <394978.r2730337726@nixpkgs.nixlore.dev>
In-Reply-To: <394978@nixpkgs.nixlore.dev>
References: <394978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394978#pullrequestreview-2730337726
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:r-ryantm/nixpkgs/83cfa06335461596960ade6b7122b28cd80c538f#xivlauncher`
builds successfully

`./result/bin/XIVLauncher.Core` successfully launches the game

Reviewed-by: witchof0x20 <witchof0x20@users.noreply.github.com>
