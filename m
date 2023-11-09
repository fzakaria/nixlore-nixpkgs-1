From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: use bash from nixpkgs for popen
Date: Thu, 09 Nov 2023 23:58:54 +0000
Message-ID: <266546.rc1388715498@nixpkgs.nixlore.dev>
In-Reply-To: <266546.patch.6d9c572be2b1@nixpkgs.nixlore.dev>
References: <266546@nixpkgs.nixlore.dev> <266546.patch.6d9c572be2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266546#discussion_r1388715498
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, mkDerivation, fetchurl, cmake
> +{ lib, stdenv, mkDerivation, fetchurl, cmake, bash

```suggestion
{ lib, stdenv, mkDerivation, fetchurl, cmake, runtimeShell
```

Arg fixup for above review item
