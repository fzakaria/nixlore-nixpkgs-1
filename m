From: "commitmaniac" <commitmaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.4.3 -> 2.5.1
Date: Wed, 16 Jul 2025 18:12:15 +0000
Message-ID: <424958.rc2211202351@nixpkgs.nixlore.dev>
In-Reply-To: <424958.rc2208444897@nixpkgs.nixlore.dev>
References: <424958@nixpkgs.nixlore.dev> <424958.rc2208444897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2211202351
X-GitHub-Login: commitmaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
> @@ -1,18 +1,23 @@
> [...]
>    pname = "pkgconf";
> -  version = "2.4.3";
> +  version = "2.5.1";
>  
> -  src = fetchurl {
> -    url = "https://distfiles.dereferenced.org/pkgconf/pkgconf-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-USA9me1XP6c0S/B8pibxDHzAlOCEasSqACO9DIPCWkE=";
> +  src = fetchFromGitHub {

The `pkgconf` README suggests [tarballs should be fetched from distfiles.ariadne.space](https://github.com/pkgconf/pkgconf/tree/pkgconf-2.5.1?tab=readme-ov-file#release-tarballs), and prior releases suggest [tarballs should only be fetched from distfiles.ariadne.space](https://github.com/pkgconf/pkgconf/tree/pkgconf-2.4.0?tab=readme-ov-file#release-tarballs). Please confirm whether this should be the case of NIxOS or whether the tarball will be fetched from GitHub.
