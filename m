From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 06 Dec 2023 16:24:20 +0000
Message-ID: <268618.rc1417619740@nixpkgs.nixlore.dev>
In-Reply-To: <268618.rc1417570210@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev> <268618.rc1417570210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#discussion_r1417619740
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
> @@ -4,26 +4,19 @@
> [...]
> -# Pick one of
> -# - ipu6 (Tiger Lake)
> -# - ipu6ep (Alder Lake)
> -, ipuVersion ? "ipu6"
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "${ipuVersion}-camera-bin";

I'd just rename it like it is called upstream and update the references TBH.
