From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hxtools: fix shebangs
Date: Fri, 14 Feb 2025 19:15:50 +0000
Message-ID: <382023.rc1956613615@nixpkgs.nixlore.dev>
In-Reply-To: <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
References: <382023@nixpkgs.nixlore.dev> <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382023#discussion_r1956613615
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -22,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    perl
> +    bash

I'd suggest adding a comment that these are for `patchShebangs`, otherwise people might think it's an error.
