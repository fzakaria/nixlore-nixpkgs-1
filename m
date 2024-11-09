From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.12 -> 6.3.6
Date: Sat, 09 Nov 2024 20:07:50 +0000
Message-ID: <345904.rc1835511671@nixpkgs.nixlore.dev>
In-Reply-To: <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
References: <345904@nixpkgs.nixlore.dev> <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345904#discussion_r1835511671
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -51,16 +51,57 @@ let
> [...]
> +    };
> +
> +    nativeBuildInputs = [ cmake ];
> +    meta = {
> +      description = "Extremely fast non-cryptographic hash algorithm";
> +      homepage = "https://github.com/manticoresoftware/xxhash";
> +      license = with lib.licenses; [ bsd2 gpl2 ];
> +      platforms = lib.platforms.all;

Does not build on Darwin, see ofborg
