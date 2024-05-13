From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jcef-jetbrains: 675 ->767
Date: Mon, 13 May 2024 17:50:37 +0000
Message-ID: <309447.c2108426548@nixpkgs.nixlore.dev>
In-Reply-To: <309447@nixpkgs.nixlore.dev>
References: <309447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309447#issuecomment-2108426548
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zlepper I was trying to test aarch64 builds since it references one of the sha hashes, but I don't have an aarch64 box to test from, so I was fixing cross-compiler errors as I ran into them. Unfortunately, gnome-vfs doesn't seem to support cross-compiling out of the box on our current recipes, but I can certainly revert that line if it will be easier to get these fixes in.

It will at least make it possible to get into the master branch from my knowledge, if it has to go through staging then it will take a while before it gets near master.

I don't have merge permissions or anything and have just tried to get into nix recently, so just giving my advice :D
