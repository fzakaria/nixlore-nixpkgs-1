From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Fri, 10 May 2024 19:54:37 +0000
Message-ID: <307792.rc1597168491@nixpkgs.nixlore.dev>
In-Reply-To: <307792.rc1597018582@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.rc1597018582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1597168491
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -201,6 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      wrapper = callPackage ./wrapper.nix { };
> +    updateScript = nix-update-script {};

It is just a wrapper to https://github.com/Mic92/nix-update - an external program -, and it is made to be interactive.

A mere `gitUpdater` should suffice.
