From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.42.0 -> 0.43.0
Date: Sun, 08 Sep 2024 19:40:22 +0000
Message-ID: <340559.rc1749337856@nixpkgs.nixlore.dev>
In-Reply-To: <340559.patch.37870b8f2e71@nixpkgs.nixlore.dev>
References: <340559@nixpkgs.nixlore.dev> <340559.patch.37870b8f2e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340559#discussion_r1749337856
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -164,9 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals enableXWayland [
>        xorg.libxcb
>        xorg.libXdmcp
> -      xorg.xcbutil
>        xorg.xcbutilerrors
> -      xorg.xcbutilrenderutil
> +      # xorg.xcbutilrenderutil

any reason to leave this in here? if so maybe a comment would be helpful.
