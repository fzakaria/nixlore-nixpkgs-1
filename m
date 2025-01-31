From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest: Does not track latest version of xanmod kernel
Date: Fri, 31 Jan 2025 00:24:53 +0000
Message-ID: <378159.c2626009903@nixpkgs.nixlore.dev>
In-Reply-To: <378159@nixpkgs.nixlore.dev>
References: <378159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378159#issuecomment-2626009903
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> its only the same because 6.12 just so happened to be the newest lts kernel, both lts and main will lag behind eventually

`linuxPackages_xanmod_stable` and `linuxPackages_xanmod_latest` both track main, not lts. lts is tracked by `linuxPackages_xanmod`. This has been the case for a while according to the git blame, so it's not just an artifact of the recent upstream LTS release. https://github.com/NixOS/nixpkgs/blob/9d3ae807ebd2981d593cddd0080856873139aa40/pkgs/top-level/linux-kernels.nix#L250-L270
