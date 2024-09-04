From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 04 Sep 2024 06:35:24 +0000
Message-ID: <302959.rc1743149890@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1742616041@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1742616041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1743149890
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel.nix b/pkgs/by-name/et/ethercat/kernel.nix
> @@ -0,0 +1,199 @@
> [...]
> +  pkg-config,
> +  stdenv,
> +  pkgs,
> +  lib,
> +  kernel,
> +}:
> +let
> +  deviceKernelCompatabilities = {

Resolved with

https://github.com/NixOS/nixpkgs/blob/14a1b28727fac1532a2b21269c0f5f0d317e4405/pkgs/by-name/et/ethercat/kernel.nix#L13-L14
