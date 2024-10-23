From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monado: install monado-vulkan-layers
Date: Wed, 23 Oct 2024 21:05:51 +0000
Message-ID: <301044.rc1813584163@nixpkgs.nixlore.dev>
In-Reply-To: <301044.patch.dcebda8c1535@nixpkgs.nixlore.dev>
References: <301044@nixpkgs.nixlore.dev> <301044.patch.dcebda8c1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301044#discussion_r1813584163
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado-vulkan-layers/package.nix b/pkgs/by-name/mo/monado-vulkan-layers/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitLab,
> +  cmake,
> +  vulkan-headers,
> +  vulkan-loader,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

I don't see `finalAttrs` used anywhere anymore. Might be worth removing.
