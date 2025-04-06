From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.32.52 -> 2.32.54
Date: Sun, 06 Apr 2025 13:16:12 +0000
Message-ID: <395227.c2781419276@nixpkgs.nixlore.dev>
In-Reply-To: <395227@nixpkgs.nixlore.dev>
References: <395227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395227#issuecomment-2781419276
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> index 571619c61ff7..fb6d419e7969 100644
> --- a/pkgs/by-name/sd/sdl2-compat/package.nix
> +++ b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -21,13 +21,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "sdl2-compat";
> -  version = "2.32.52";
> +  version = "2.32.54";
>  
>    src = fetchFromGitHub {
>      owner = "libsdl-org";
>      repo = "sdl2-compat";
>      tag = "release-${finalAttrs.version}";
> -    hash = "sha256-adtFcBFclfub//KGpxqObuTIZbh9r4k/jdJEnP1Hzpw=";
> +    hash = "sha256-tkiKJ/YPipeqAiioWZKlL1dXKPnvbW57v97rtITpV0Y=";
>    };
>  
>    nativeBuildInputs = [
> @@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postFixup = ''
>      # allow as a drop in replacement for SDL2
>      # Can be removed after treewide switch from pkg-config to pkgconf
> -    ln -s $dev/lib/pkgconfig/sdl2_compat.pc $dev/lib/pkgconfig/sdl2.pc
> +    ln -s $dev/lib/pkgconfig/sdl2-compat.pc $dev/lib/pkgconfig/sdl2.pc
>    '';
>  
>    passthru = {
> ```

I applied it.
