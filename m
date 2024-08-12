From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 23:11:21 +0000
Message-ID: <334206.rc1714461240@nixpkgs.nixlore.dev>
In-Reply-To: <334206.rc1714282116@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.rc1714282116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714461240
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -29,37 +27,33 @@
> [...]
>  , hiredis
>  , libiconv
> -, zlib
> -, libXrandr
> -, libX11
>  , ninja
>  , prometheus-cpp
> -, mesa

If you actually read the commit you will see that the only `mesa` dependency was behind a Darwin conditional…
