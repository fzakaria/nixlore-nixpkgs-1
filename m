From: "AaronVerDow" <AaronVerDow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-epsilon: add .desktop file
Date: Fri, 14 Mar 2025 16:08:09 +0000
Message-ID: <382979.rc1995848099@nixpkgs.nixlore.dev>
In-Reply-To: <382979.rc1990018332@nixpkgs.nixlore.dev>
References: <382979@nixpkgs.nixlore.dev> <382979.rc1990018332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382979#discussion_r1995848099
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
> @@ -47,9 +53,28 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin
>      cp -r ./output/release/simulator/linux/* $out/bin/
>  
> +    # To build this svg:
> +    # copy white path from ion/src/simulator/assets/icon_mask.svg
> +    # paste into ion/src/simulator/assets/logo.svg and change fill to #edb14b

I've added a commit that builds the logo from source.
