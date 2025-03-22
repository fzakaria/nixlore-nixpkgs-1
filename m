From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcevcdec: 3.2.1 -> 3.3.5
Date: Sat, 22 Mar 2025 23:11:53 +0000
Message-ID: <392115.rc2008969285@nixpkgs.nixlore.dev>
In-Reply-To: <392115.patch.43fc86ffb7a2@nixpkgs.nixlore.dev>
References: <392115@nixpkgs.nixlore.dev> <392115.patch.43fc86ffb7a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392115#discussion_r2008969285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
> @@ -31,17 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      tag = finalAttrs.version;
> -    hash = "sha256-Nf0YntB1A3AH0MTXlfUHhxYbzZqeB0EH9Fe9Xrqdsts=";
> +    hash = "sha256-PcV31lLABv7SGzrD/+rR9j1Z9/uZrp1hFPdW0EZwOqc=";
>    };
>  
> -  patches = [
> -    # fix for build with GCC 14
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
