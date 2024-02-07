From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Wed, 07 Feb 2024 08:39:42 +0000
Message-ID: <283431.rc1481090236@nixpkgs.nixlore.dev>
In-Reply-To: <283431.rc1475290944@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.rc1475290944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1481090236
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchgit, cmake }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gsc";
> +  version = "1.2";

Actually, it's version 1.3 according to the binary!

```
[bzizou@bart:~/git/cigri]$ gsc
How to search the Guide Star Catalogue (GSC-ACT or GSC1.3) by coordinates.
```
