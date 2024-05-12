From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vevor-cups: init at 1.0.2
Date: Sun, 12 May 2024 22:56:48 +0000
Message-ID: <310274.rc1597730245@nixpkgs.nixlore.dev>
In-Reply-To: <310274.patch.1694a9f19d89@nixpkgs.nixlore.dev>
References: <310274@nixpkgs.nixlore.dev> <310274.patch.1694a9f19d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310274#discussion_r1597730245
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vevor-cups/package.nix b/pkgs/by-name/ve/vevor-cups/package.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchurl, pkgs, lib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vevor-cups";

```suggestion
  pname = "vevor-cups";
```
