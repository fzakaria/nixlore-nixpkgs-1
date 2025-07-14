From: "commitmaniac" <commitmaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.4.3 -> 2.5.1
Date: Mon, 14 Jul 2025 20:59:12 +0000
Message-ID: <424958.rc2205818398@nixpkgs.nixlore.dev>
In-Reply-To: <424958.rc2204762990@nixpkgs.nixlore.dev>
References: <424958@nixpkgs.nixlore.dev> <424958.rc2204762990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2205818398
X-GitHub-Login: commitmaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "pkgconf";
> -  version = "2.4.3";
> +  version = "2.5.1";
>  
>    src = fetchurl {
> -    url = "https://distfiles.dereferenced.org/pkgconf/pkgconf-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-USA9me1XP6c0S/B8pibxDHzAlOCEasSqACO9DIPCWkE=";
> +    url = "https://distfiles.ariadne.space/pkgconf/pkgconf-${finalAttrs.version}.tar.xz";

Resolved in latest commit
