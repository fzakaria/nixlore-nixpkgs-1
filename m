From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Sat, 11 May 2024 09:04:36 +0000
Message-ID: <307792.rc1597405693@nixpkgs.nixlore.dev>
In-Reply-To: <307792.rc1597018582@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.rc1597018582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1597405693
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -201,6 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      wrapper = callPackage ./wrapper.nix { };
> +    updateScript = nix-update-script {};

Note that upstream has moved to fossil (instead of git), but for now adding auto-update infrastructure for the git mirrors is still fine.
