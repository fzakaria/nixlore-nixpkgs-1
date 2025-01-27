From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Mon, 27 Jan 2025 13:52:24 +0000
Message-ID: <376957.rc1930563910@nixpkgs.nixlore.dev>
In-Reply-To: <376957.patch.845471603aee@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev> <376957.patch.845471603aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#discussion_r1930563910
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/add-determinism/package.nix b/pkgs/by-name/ad/add-determinism/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  zlib,
> +  python3,
> +  stdenv,
> +  ...

Using omitted args in callPackage args is not an expected usage. It may not work properly with overrides.
