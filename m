From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Tue, 18 Jun 2024 04:46:22 +0000
Message-ID: <319907.rc1643773702@nixpkgs.nixlore.dev>
In-Reply-To: <319907.rc1643769892@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.rc1643769892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1643773702
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, ocaml_oasis, ocaml, findlib, ocamlbuild }:
>  
>  { pname, version, nativeBuildInputs ? [], meta ? { platforms = ocaml.meta.platforms or []; },
> -  minimumOCamlVersion ? null,
> +  minimalOCamlVersion ? null,

I'm not sure I properly understand what you mean. I have replaced the references of `minimumOCamlVersion` with `minimalOCamlVersion`. What do you suggest to be done exactly?
