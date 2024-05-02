From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Thu, 02 May 2024 08:55:21 +0000
Message-ID: <307833.rc1587290435@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585941535@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585941535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1587290435
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -362,7 +363,7 @@ stdenv.mkDerivation (finalAttrs: {
>          for engine in BLENDER_EEVEE CYCLES; do
>            echo "Rendering with $engine..."
>            # Beware that argument order matters
> -          ${finalAttrs.finalPackage}/${BLENDER_EXE} \
> +          ${finalAttrs.finalPackage}/bin/blender \

alright, lets set an example :-D
