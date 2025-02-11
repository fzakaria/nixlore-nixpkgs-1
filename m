From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavolctld: init at 1.0.1
Date: Tue, 11 Feb 2025 18:12:58 +0000
Message-ID: <381074.rc1951349525@nixpkgs.nixlore.dev>
In-Reply-To: <381074.patch.1658034b618c@nixpkgs.nixlore.dev>
References: <381074@nixpkgs.nixlore.dev> <381074.patch.1658034b618c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381074#discussion_r1951349525
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pavolctld/package.nix b/pkgs/by-name/pa/pavolctld/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchzip,
> +  libpulseaudio,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

use finalAttrs pattern
