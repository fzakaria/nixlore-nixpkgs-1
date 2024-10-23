From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpsolve: switch to GitHub repository as source
Date: Wed, 23 Oct 2024 19:39:18 +0000
Message-ID: <347159.rc1813430572@nixpkgs.nixlore.dev>
In-Reply-To: <347159.patch.e5888c35ddf7@nixpkgs.nixlore.dev>
References: <347159@nixpkgs.nixlore.dev> <347159.patch.e5888c35ddf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347159#discussion_r1813430572
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mpsolve/default.nix b/pkgs/applications/science/math/mpsolve/default.nix
> @@ -1,25 +1,34 @@
> [...]
> +, gitUpdater
>  , gmp
> +, gtk3
>  , pkg-config
>  , qtbase
>  , wrapQtAppsHook
> -, gtk3
> +, yacc

yacc has been renamed to bison
