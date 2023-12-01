From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Fri, 01 Dec 2023 11:53:53 +0000
Message-ID: <270909.rc1412015430@nixpkgs.nixlore.dev>
In-Reply-To: <270909.rc1409804937@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev> <270909.rc1409804937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#discussion_r1412015430
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/0_9_7.nix b/pkgs/development/tools/rust/cargo-pgrx/0_9_7.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchCrate, rustPlatform, pkg-config, openssl, Security }:
> +
> +let
> +  pname = "cargo-pgrx";
> +  version = "0.9.7";
> +in
> +rustPlatform.buildRustPackage rec {

took some fiddling with overriding the `cargoDeps`, but got it working :tada:
