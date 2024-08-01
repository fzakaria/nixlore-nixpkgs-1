From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.linol:_0.5_=E2=86=92_0.6?=
Date: Thu, 01 Aug 2024 08:41:05 +0000
Message-ID: <331337.rc1699678162@nixpkgs.nixlore.dev>
In-Reply-To: <331337.patch.467d6e004342@nixpkgs.nixlore.dev>
References: <331337@nixpkgs.nixlore.dev> <331337.patch.467d6e004342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331337#discussion_r1699678162
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -24,6 +24,8 @@ ocamlPackages.buildDunePackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [ ./linol.patch ];

Please add a comment or name the patch appropiately to indicate why the patch is needed, or what it does.
