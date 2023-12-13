From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbmuxd2: unstable-2022-02-07 -> unstable-2023-12-12
Date: Wed, 13 Dec 2023 13:12:02 +0000
Message-ID: <273735.rc1425335823@nixpkgs.nixlore.dev>
In-Reply-To: <273735.patch.ec50f136903d@nixpkgs.nixlore.dev>
References: <273735@nixpkgs.nixlore.dev> <273735.patch.ec50f136903d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273735#discussion_r1425335823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd2/default.nix b/pkgs/tools/misc/usbmuxd2/default.nix
> @@ -38,23 +38,15 @@
> [...]
>      repo = pname;
> -    rev = "753b79eaf317c56df6c8b1fb6da5847cc54a0bb0";
> -    hash = "sha256-T9bt3KOJwFpdPeFuXfBhkBZNaNzix3Q3D47vASR+fVg=";
> +    rev = "a96527e98cf4aaf2bba42bde61e1095a51f20371";
> +    hash = "sha256-Gyp2a0GynySYSajN/zY6FflAirxBon9AedCZxu8R/+k=";
>    };
>  
> -  patches = [

Please remove the unused fetchpatch from inputs.
