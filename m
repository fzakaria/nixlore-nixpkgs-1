From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix icon sizes
Date: Wed, 16 Oct 2024 10:20:47 +0000
Message-ID: <348918.rc1802820123@nixpkgs.nixlore.dev>
In-Reply-To: <348918.rc1802766676@nixpkgs.nixlore.dev>
References: <348918@nixpkgs.nixlore.dev> <348918.rc1802766676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348918#discussion_r1802820123
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -88,9 +90,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mkdir -p $dir
> +      rsvg-convert \
> +        --keep-aspect-ratio \
> +        --width $size \
> +        --height $size \
> +        --output $dir/com.heroicgameslauncher.hgl.png \
> +        $out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg
> +    done

I did the modifications, but I wasn't able to test it yet.
