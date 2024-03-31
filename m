From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ut1999: add x86_64-darwin, aarch64-linux, i686-linux support, innoextract: enable on darwin
Date: Sun, 31 Mar 2024 05:49:29 +0000
Message-ID: <300203.rc1545551753@nixpkgs.nixlore.dev>
In-Reply-To: <300203.patch.9c9dc1f366ee@nixpkgs.nixlore.dev>
References: <300203@nixpkgs.nixlore.dev> <300203.patch.9c9dc1f366ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300203#discussion_r1545551753
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -30,14 +30,18 @@ in stdenv.mkDerivation rec {
> [...]
>      i686-linux = fetchurl {
>        url = "https://github.com/OldUnreal/UnrealTournamentPatches/releases/download/v${version}/OldUnreal-UTPatch${version}-Linux-x86.tar.bz2";
>        hash = "sha256-1JsFKuAAj/LtYvOUPFu0Hn+zvY3riW0YlJbLd4UnaKU=";
>      };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/OldUnreal/UnrealTournamentPatches/releases/download/v${version}/OldUnreal-UTPatch${version}-macOS-Sonoma.dmg";
> +      hash = "sha256-TbhJbOH4E5WOb6XR9dmqLkXziK3/CzhNjd1ypBkkmvw=";
> +    };

A cleaner diff will be achieved if this would have been left in place.
