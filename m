From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brill: init at 4.000.073
Date: Wed, 22 Nov 2023 20:58:11 +0000
Message-ID: <267038.rc1402705556@nixpkgs.nixlore.dev>
In-Reply-To: <267038.rc1400101170@nixpkgs.nixlore.dev>
References: <267038@nixpkgs.nixlore.dev> <267038.rc1400101170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267038#discussion_r1402705556
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brill/package.nix b/pkgs/by-name/br/brill/package.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

Done! Thanks!
