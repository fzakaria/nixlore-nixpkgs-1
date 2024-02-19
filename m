From: "Ruin0x11" <Ruin0x11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add EasyRPG core
Date: Mon, 19 Feb 2024 15:59:30 +0000
Message-ID: <289443.c1952765730@nixpkgs.nixlore.dev>
In-Reply-To: <289443@nixpkgs.nixlore.dev>
References: <289443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289443#issuecomment-1952765730
X-GitHub-Login: Ruin0x11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what happened but instead of using `nix-shell -p nix-prefetch-github` I did `nix shell nixpkgs#nix-prefetch-github` instead and it works. It seems the former kept pulling in version `7.0.0` instead of `7.1.0` no matter what I did.
