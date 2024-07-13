From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdbook: 0.4.37 -> 0.4.40
Date: Sat, 13 Jul 2024 06:44:45 +0000
Message-ID: <324432.rc1676772270@nixpkgs.nixlore.dev>
In-Reply-To: <324432.patch.2caa06582ca2@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev> <324432.patch.2caa06582ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432#discussion_r1676772270
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook/package.nix b/pkgs/by-name/md/mdbook/package.nix
> @@ -1,17 +1,17 @@
> -{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices, installShellFiles }:
> -
> -rustPlatform.buildRustPackage rec {
> +{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices, installShellFiles }: let

I'd recommend formatting the file with `nixfmt-rfc-style`.
