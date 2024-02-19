From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add EasyRPG core
Date: Mon, 19 Feb 2024 16:19:21 +0000
Message-ID: <289443.c1952802118@nixpkgs.nixlore.dev>
In-Reply-To: <289443@nixpkgs.nixlore.dev>
References: <289443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289443#issuecomment-1952802118
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what happened but instead of using `nix-shell -p nix-prefetch-github` I did `nix shell nixpkgs#nix-prefetch-github` instead and it works. It seems the former kept pulling in version `7.0.0` instead of `7.1.0` no matter what I did.

How are you running this script? It should pin the correct version of `nixpkgs`, as long as you run as `pkgs/applications/emulators/retroarch/update_cores.py` it should work correctly.
