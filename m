From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Wed, 29 Nov 2023 20:01:25 +0000
Message-ID: <270909.rc1409804937@nixpkgs.nixlore.dev>
In-Reply-To: <270909@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#discussion_r1409804937
X-GitHub-Login: kirillrdy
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

instead of copying a file, is it possible to just override `src` and `version` ? ( and perhaps `checkFlags`)
