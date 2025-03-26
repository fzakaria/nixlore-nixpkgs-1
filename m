From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Wed, 26 Mar 2025 22:01:20 +0000
Message-ID: <393509.rc2015056578@nixpkgs.nixlore.dev>
In-Reply-To: <393509.rc2015053477@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.rc2015053477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2015056578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -0,0 +1,286 @@
> [...]
> +  # passthru tests
> +  pkgsi686Linux,
> +  pkgsStatic,
> +  runCommand,
> +  pkgs,
> +}:
> +let
> +  self = stdenv.mkDerivation {

In current form yes, but I think I might need `self` for perl bindings later.
