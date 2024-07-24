From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Wed, 24 Jul 2024 14:01:35 +0000
Message-ID: <294314.rc1689877567@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1689598187@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1689598187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1689877567
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -60,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "man"
>    ];
>  
> +  # TODO: investigate how to prepare the dependencies (and study the dark
> +  # corners of cross-compilation in Nixpkgs)

I tried pkgsMusl it, without success.

Nonetheless the build fails even in native mode, because the various dependencies are not in their proper places.
