From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 02:44:55 +0000
Message-ID: <307371.rc1582000962@nixpkgs.nixlore.dev>
In-Reply-To: <307371.patch.768e3b133718@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.patch.768e3b133718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582000962
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +{ lib
> +, fetchFromGitHub
> +, nix-update-script
> +, stdenv
> +, testers
> +, validatePkgConfig
> +, cmake
> +}:

```suggestion
{
  lib,
  cmake,
  fetchFromGitHub,
  nix-update-script,
  stdenv,
  testers,
  validatePkgConfig,
}:
```

New formatter rules.
