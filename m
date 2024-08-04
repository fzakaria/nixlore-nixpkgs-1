From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20240422 -> 20240728
Date: Sun, 04 Aug 2024 13:47:11 +0000
Message-ID: <332084.rc1703209576@nixpkgs.nixlore.dev>
In-Reply-To: <332084.patch.25f283f361f8@nixpkgs.nixlore.dev>
References: <332084@nixpkgs.nixlore.dev> <332084.patch.25f283f361f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332084#discussion_r1703209576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
> @@ -1,28 +1,19 @@
> -{ lib
> -, stdenv
> -, fetchFromGitHub
> -, bison
> -, buildPackages
> -, installShellFiles
> -}:
> +{ lib, stdenv, fetchFromGitHub, bison, buildPackages, installShellFiles }:

1. What is happening with the Nix formatter? Lists like these should be in a form similar to

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  . . .
}
```
