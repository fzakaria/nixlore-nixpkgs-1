From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mmap: 1.1.0 -> 1.2.0
Date: Tue, 10 Jun 2025 15:17:11 +0000
Message-ID: <415186.rc2138179107@nixpkgs.nixlore.dev>
In-Reply-To: <415186.patch.c2c291e76530@nixpkgs.nixlore.dev>
References: <415186@nixpkgs.nixlore.dev> <415186.patch.c2c291e76530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415186#discussion_r2138179107
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mmap/default.nix b/pkgs/development/ocaml-modules/mmap/default.nix
> @@ -2,22 +2,31 @@
> [...]
>  }:
>  
>  buildDunePackage rec {
>    pname = "mmap";
> -  version = "1.1.0";
> +  version = "1.2.0";
>  
>    useDune2 = true;

Please remove this (legacy) line!
