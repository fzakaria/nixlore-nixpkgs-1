From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stepmania: fix `aarch64-linux` build by using libpng from nixpkgs
Date: Sat, 03 Feb 2024 03:54:20 +0000
Message-ID: <285946.rc1476933741@nixpkgs.nixlore.dev>
In-Reply-To: <285946.patch.9bb9d548ad4c@nixpkgs.nixlore.dev>
References: <285946@nixpkgs.nixlore.dev> <285946.patch.9bb9d548ad4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285946#discussion_r1476933741
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
> @@ -11,6 +11,7 @@
>  , gtk2
>  , libmad
>  , libogg
> +, libpng

Currently this line isn't really doing anything, FYI
