From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linenoise: 1.0.10 -> 1.0-34-g93b2db9
Date: Sun, 31 Dec 2023 19:58:30 +0000
Message-ID: <276618.rc1438924412@nixpkgs.nixlore.dev>
In-Reply-To: <276618.patch.f24dc6400176@nixpkgs.nixlore.dev>
References: <276618@nixpkgs.nixlore.dev> <276618.patch.f24dc6400176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276618#discussion_r1438924412
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -1,29 +1,36 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ fetchFromGitHub, lib, stdenv, validatePkgConfig }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, validatePkgConfig
}:
```
it's nicer to read
