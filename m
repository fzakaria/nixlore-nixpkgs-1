From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/ocaml: deprecate minimumOCamlVersion (pass 2)
Date: Tue, 01 Oct 2024 13:58:32 +0000
Message-ID: <345708.rc1782919121@nixpkgs.nixlore.dev>
In-Reply-To: <345708.patch.a65fe5963e63@nixpkgs.nixlore.dev>
References: <345708@nixpkgs.nixlore.dev> <345708.patch.a65fe5963e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345708#discussion_r1782919121
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
> @@ -1,7 +1,7 @@
>  { lib, buildDunePackage, fetchurl }:
>  
>  buildDunePackage rec {
> -  minimumOCamlVersion = "4.02.3";
> +  minimalOCamlVersion = "4.02.3";

```suggestion
```
