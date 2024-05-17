From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Fri, 17 May 2024 11:32:33 +0000
Message-ID: <310112.rc1604830749@nixpkgs.nixlore.dev>
In-Reply-To: <310112.patch.9f26f1be1165@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.patch.9f26f1be1165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1604830749
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/duppy/default.nix b/pkgs/development/ocaml-modules/duppy/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, buildDunePackage, fetchFromGitHub, ocaml_pcre }:
> +{ lib, buildDunePackage, fetchFromGitHub, re }:
>  
>  buildDunePackage rec {
>    pname = "duppy";
> -  version = "0.9.3";
> +  version = "0.9.4";

```suggestion
  version = "0.9.4";

  minimalOCamlVersion = "4.07";
```
