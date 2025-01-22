From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] cpupower: add `which` to nativeBuildInputs
Date: Wed, 22 Jan 2025 21:00:35 +0000
Message-ID: <375631.rc1925957737@nixpkgs.nixlore.dev>
In-Reply-To: <375631.patch.4d1d8f627203@nixpkgs.nixlore.dev>
References: <375631@nixpkgs.nixlore.dev> <375631.patch.4d1d8f627203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375631#discussion_r1925957737
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
> @@ -1,17 +1,10 @@
> [...]
> -  lib,
> -  stdenv,
> -  buildPackages,
> -  kernel,
> -  pciutils,
> -  gettext,
> -}:
> +{ lib, stdenv, buildPackages, kernel, pciutils, gettext, which }:

Please format with nixfmt.
