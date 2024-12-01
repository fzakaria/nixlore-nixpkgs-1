From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfmt: wrap cargo-fmt with cargo
Date: Sun, 01 Dec 2024 12:46:17 +0000
Message-ID: <291578.rc1864881380@nixpkgs.nixlore.dev>
In-Reply-To: <291578.rc1864815366@nixpkgs.nixlore.dev>
References: <291578@nixpkgs.nixlore.dev> <291578.rc1864815366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291578#discussion_r1864881380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -1,6 +1,14 @@
> -{ lib, stdenv, rustPlatform, rustc, Security, asNightly ? false }:
> -
> -rustPlatform.buildRustPackage rec {
> +{ lib
> +, stdenv

This is soon to be done treewide anyway, no need to keep us busy with that in individual PRs unless the files where formatted previously.
