From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.eio:_0.12_=E2=86=92_0.13?=
Date: Fri, 03 Nov 2023 06:15:34 +0000
Message-ID: <265029.rc1381193006@nixpkgs.nixlore.dev>
In-Reply-To: <265029.patch.9c905d311da9@nixpkgs.nixlore.dev>
References: <265029@nixpkgs.nixlore.dev> <265029.patch.9c905d311da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265029#discussion_r1381193006
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
> @@ -18,14 +18,14 @@
>  
>  buildDunePackage rec {
>    pname = "eio";
> -  version = "0.12";
> +  version = "0.13";
>  
>    minimalOCamlVersion = "5.0";

This is no longer true. And that breaks `wayland-proxy-virtwl`: you may consider keeping version 0.12 around for compatibility with OCaml 5.0.
