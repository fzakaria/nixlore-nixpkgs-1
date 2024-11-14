From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.postgresql: 5.0.0 -> 5.1.3
Date: Thu, 14 Nov 2024 20:26:44 +0000
Message-ID: <354230.rc1842848046@nixpkgs.nixlore.dev>
In-Reply-To: <354230.rc1842793592@nixpkgs.nixlore.dev>
References: <354230@nixpkgs.nixlore.dev> <354230.rc1842793592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354230#discussion_r1842848046
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildDunePackage rec {
>    pname = "postgresql";
> -  version = "5.0.0";
> +  version = "5.1.0";
>  
>    useDune2 = true;

Indeed, the minimal ocaml version in the opam metadata is now 4.12 so `minimalOCamlVersion` should be updated to that as well.
