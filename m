From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspf2: 2.2.12 -> 2.2.13 and make deps strict
Date: Thu, 19 Oct 2023 12:29:49 +0000
Message-ID: <261633.rc1365444966@nixpkgs.nixlore.dev>
In-Reply-To: <261633.patch.52574a4db602@nixpkgs.nixlore.dev>
References: <261633@nixpkgs.nixlore.dev> <261633.patch.52574a4db602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261633#discussion_r1365444966
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspf2/default.nix b/pkgs/development/libraries/libspf2/default.nix
> @@ -1,23 +1,18 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, fetchpatch }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook }:

```suggestion
{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
```
