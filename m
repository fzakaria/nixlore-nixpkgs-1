From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.linol:_0.5_=E2=86=92_0.6?=
Date: Thu, 01 Aug 2024 12:13:12 +0000
Message-ID: <331337.rc1700036141@nixpkgs.nixlore.dev>
In-Reply-To: <331337.rc1699678162@nixpkgs.nixlore.dev>
References: <331337@nixpkgs.nixlore.dev> <331337.rc1699678162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331337#discussion_r1700036141
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -24,6 +24,8 @@ ocamlPackages.buildDunePackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [ ./linol.patch ];

Thanks for your careful review. I think your comments have been addressed.
