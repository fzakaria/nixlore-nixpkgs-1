From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stduuid: fix cmake version
Date: Mon, 29 Apr 2024 12:42:38 +0000
Message-ID: <307320.rc1583028613@nixpkgs.nixlore.dev>
In-Reply-To: <307320.patch.4d9be9dc7d38@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev> <307320.patch.4d9be9dc7d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320#discussion_r1583028613
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stduuid/default.nix b/pkgs/development/libraries/stduuid/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, cmake, fetchFromGitHub, lib }: let
> +{ stdenv, cmake, fetchFromGitHub, fetchpatch, lib }: let
>    version = "1.2.3";
>  in stdenv.mkDerivation {
>    name = "stduuid-${version}";

Well, this expression is certainly very old.

```suggestion
  pname = "stduuid";
```
