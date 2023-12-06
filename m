From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Wed, 06 Dec 2023 20:17:17 +0000
Message-ID: <262650.rc1417931462@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376262797@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376262797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1417931462
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -13,15 +13,10 @@
>  let
>    pname = "maptool";
>    version = "1.13.2";
> -  repoBase = "https://github.com/RPTools/${pname}";
> +  repoBase = "https://github.com/RPTools/maptool";

Sandro probably meant that the deduplication is unnecessary and that one should simply write `url = "https://github.com/RPTools/maptool.git";` instead.
