From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 24 Aug 2024 09:32:48 +0000
Message-ID: <264126.rc1729871805@nixpkgs.nixlore.dev>
In-Reply-To: <264126.patch.dfd8a367d7e6@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.patch.dfd8a367d7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1729871805
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -9,18 +9,28 @@ assert (!blas.isILP64) && (!lapack.isILP64);
>  
>  stdenv.mkDerivation rec {
>    pname = "giac${lib.optionalString enableGUI "-with-xcas"}";
> -  version = "1.9.0-43"; # TODO try to remove preCheck phase on upgrade
> +  version = "1.9.0-993";

```suggestion
  version = "1.9.0-993"; # TODO try to remove preCheck phase on upgrade
```
I still have hope that I will have time to fix the `!enableGui` tests :)
