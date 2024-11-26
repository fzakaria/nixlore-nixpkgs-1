From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: don't propagate unnecessary build inputs
Date: Tue, 26 Nov 2024 21:37:54 +0000
Message-ID: <292568.rc1859258938@nixpkgs.nixlore.dev>
In-Reply-To: <292568.r2462723955@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev> <292568.r2462723955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568#discussion_r1859258938
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -92,5 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.libtiff;
>      platforms = platforms.unix;
>      pkgConfigModules = [ "libtiff-4" ];
> +    maintainers = teams.geospatial.members;

Tiff is not specific to GIS so this is not ideal, but as there was no maintainer before, better adopt it yes. Let's hope more maintainers steps in.
