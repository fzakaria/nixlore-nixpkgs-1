From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 23:28:37 +0000
Message-ID: <334206.rc1714470640@nixpkgs.nixlore.dev>
In-Reply-To: <334206.rc1714283099@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.rc1714283099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714470640
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -29,37 +27,33 @@
> [...]
>  , OpenAL ? openal
>  , Carbon
>  , Cocoa
> -, withTouchSupport ? false
> +, Kernel
>  , buildClient ? true
>  , buildServer ? true
>  }:

> That’s worse for splicing

AFAICR it is exactly the opposite.

The title of that dreadful issue is, precisely, _Discourage/prohibit inheriting from package sets in callPackage_ - and the example given was precisely Darwin Apple SDK: https://github.com/NixOS/nixpkgs/issues/204303

However, [as it was said before](https://discourse.nixos.org/t/frustrations-about-splicing/49607), splicing is dark magic.
I prefer to [see dark magicians fighting one against other about splicing-of-the-gaps](https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1617172095) instead of being in the middle of this crossfire.
