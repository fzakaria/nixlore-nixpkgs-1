From: "AaronVerDow" <AaronVerDow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-epsilon: add .desktop file
Date: Wed, 12 Mar 2025 16:39:47 +0000
Message-ID: <382979.rc1991892494@nixpkgs.nixlore.dev>
In-Reply-To: <382979.rc1990018332@nixpkgs.nixlore.dev>
References: <382979@nixpkgs.nixlore.dev> <382979.rc1990018332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382979#discussion_r1991892494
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

I'm not sure that we should in case these logos change.  The layers aren't labeled so it would be very easy for this logic to break.
