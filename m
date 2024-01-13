From: "FanBB2333" <FanBB2333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mos: init at 3.4.1
Date: Sat, 13 Jan 2024 02:24:37 +0000
Message-ID: <278645.rc1451104771@nixpkgs.nixlore.dev>
In-Reply-To: <278645.rc1447993529@nixpkgs.nixlore.dev>
References: <278645@nixpkgs.nixlore.dev> <278645.rc1447993529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278645#discussion_r1451104771
X-GitHub-Login: FanBB2333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mos/package.nix b/pkgs/by-name/mo/mos/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, undmg
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "Mos";

Thanks! Already changed.
