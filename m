From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.rocm-bandwidth-test: init at 6.3.3
Date: Thu, 12 Jun 2025 02:23:38 +0000
Message-ID: <415742.rc2141487877@nixpkgs.nixlore.dev>
In-Reply-To: <415742.rc2141349174@nixpkgs.nixlore.dev>
References: <415742@nixpkgs.nixlore.dev> <415742.rc2141349174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415742#discussion_r2141487877
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/6/rocm-bandwidth-test/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  rocmPackages,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

fixed
