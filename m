From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhirLib: 20230608 -> 20231231
Date: Fri, 17 May 2024 08:16:44 +0000
Message-ID: <290480.rc1604534520@nixpkgs.nixlore.dev>
In-Reply-To: <290480.patch.e8ee3b0a9b51@nixpkgs.nixlore.dev>
References: <290480@nixpkgs.nixlore.dev> <290480.patch.e8ee3b0a9b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290480#discussion_r1604534520
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
> @@ -2,14 +2,14 @@
>  
>  buildDunePackage rec {
>    pname = "menhirLib";
> -  version = "20230608";
> +  version = "20231231";

```suggestion
  version = "20231231";
  
  minimalOCamlVersion = "4.03";
```
