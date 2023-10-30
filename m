From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 23:29:12 +0000
Message-ID: <262650.rc1376900061@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376262797@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376262797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376900061
X-GitHub-Login: rhendric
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

Nope, this deduplicates the base repository URL between the source and the update script.
