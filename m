From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: don't propagate unnecessary build inputs
Date: Thu, 28 Nov 2024 12:39:34 +0000
Message-ID: <292568.rc1862104675@nixpkgs.nixlore.dev>
In-Reply-To: <292568.rc1859258938@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev> <292568.rc1859258938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568#discussion_r1862104675
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -92,5 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.libtiff;
>      platforms = platforms.unix;
>      pkgConfigModules = [ "libtiff-4" ];
> +    maintainers = teams.geospatial.members;

libtiff is already maintained by [us](https://github.com/NixOS/nixpkgs/blob/595e00cbcac55249c2f27998472210b71c129227/pkgs/by-name/li/libtiff/package.nix#L107) :).
