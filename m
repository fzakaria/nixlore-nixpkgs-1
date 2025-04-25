From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ixgbe: 6.0.6
Date: Fri, 25 Apr 2025 10:59:23 +0000
Message-ID: <401348.rc2060023000@nixpkgs.nixlore.dev>
In-Reply-To: <401348.r2793750748@nixpkgs.nixlore.dev>
References: <401348@nixpkgs.nixlore.dev> <401348.r2793750748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401348#discussion_r2060023000
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ixgbe/default.nix b/pkgs/os-specific/linux/ixgbe/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  kmod,
> +  linuxHeaders,
> +  fetchFromGitHub,
> +  which,
> +  kernelModuleMakeFlags,
> +}:
> +
> +stdenv.mkDerivation rec {

use of `rec` is not recommended in those times, `(finalAttrs:` is preferred instead
