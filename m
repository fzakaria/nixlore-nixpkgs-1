From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.127.05 -> 550.135
Date: Mon, 25 Nov 2024 18:33:13 +0000
Message-ID: <358567.rc1857165696@nixpkgs.nixlore.dev>
In-Reply-To: <358567.rc1857153014@nixpkgs.nixlore.dev>
References: <358567@nixpkgs.nixlore.dev> <358567.rc1857153014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358567#discussion_r1857165696
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, callPackage, fetchFromGitHub, fetchgit, fetchpatch, stdenv, pkgsi686Linux }:
> +{ lib, callPackage, fetchFromGitHub, fetchgit, fetchpatch, fetchzip, stdenv, pkgsi686Linux }:

Done, we could also backport it since the 24.11 release isn't official yet?
