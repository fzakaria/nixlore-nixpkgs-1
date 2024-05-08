From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Wed, 08 May 2024 13:48:33 +0000
Message-ID: <309886.rc1594066716@nixpkgs.nixlore.dev>
In-Reply-To: <309886.rc1594042384@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.rc1594042384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1594066716
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "bombsquad";
> +  version = "1.7.34";
> +  sourceRoot = ".";
> +  src = fetchurl {
> +    url = "https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";
> +    hash = archive.hash;

Fixed.
