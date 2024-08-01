From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.linol:_0.5_=E2=86=92_0.6?=
Date: Thu, 01 Aug 2024 08:39:11 +0000
Message-ID: <331337.rc1699669591@nixpkgs.nixlore.dev>
In-Reply-To: <331337.patch.467d6e004342@nixpkgs.nixlore.dev>
References: <331337@nixpkgs.nixlore.dev> <331337.patch.467d6e004342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331337#discussion_r1699669591
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
> @@ -1,22 +1,15 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-ULPOB/hb+2VXDB/eK66WDDh/wj0bOwUt0tZsiIXqndo=";
> -  };
> -
> -  patches = fetchpatch {
> -    url = "https://github.com/c-cube/linol/commit/d8ebcf9a60f1e7251d14cdcd0b2ebd5b7f8eec6d.patch";
> -    hash = "sha256-JHR0P0X3ep5HvDWW43dMb452/WsFKS4e+5Qhk4MzaxQ=";
> +  src = fetchurl {

Is there a reason you switched from Github source to the download artefact? (If so, a comment or a note in the commit message would be appreciated)
