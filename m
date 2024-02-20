From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbe: 1.1 -> 1.2
Date: Tue, 20 Feb 2024 10:08:31 +0000
Message-ID: <289276.rc1495556235@nixpkgs.nixlore.dev>
In-Reply-To: <289276.patch.0ea6716339cb@nixpkgs.nixlore.dev>
References: <289276@nixpkgs.nixlore.dev> <289276.patch.0ea6716339cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289276#discussion_r1495556235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
> @@ -1,23 +1,24 @@
> -{ lib, stdenv
> +{ lib
> +, stdenv
>  , fetchzip
>  , callPackage
> +,

```suggestion
```
