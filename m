From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormlib: 9.22 -> 9.23
Date: Sat, 20 Apr 2024 03:58:02 +0000
Message-ID: <305444.rc1573139018@nixpkgs.nixlore.dev>
In-Reply-To: <305444.patch.95642f474c4e@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev> <305444.patch.95642f474c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444#discussion_r1573139018
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
> @@ -1,41 +1,60 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, bzip2, libtomcrypt, zlib, darwin }:
> +{
> +  lib,

I think the common format is still:
```
{ lib
, bzip2
, ...
}
```
