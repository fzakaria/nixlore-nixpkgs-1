From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 12:25:31 +0000
Message-ID: <384531.rc1979325726@nixpkgs.nixlore.dev>
In-Reply-To: <384531.rc1978323054@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.rc1978323054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979325726
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +let
> +  inherit (darwin.apple_sdk.frameworks) Foundation;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sdl3-image";
> +  version = "3.2.0";

~~SDL_Image `>=3.2.2` depends on SDL3 `3.2.6` (nixpkgs is at `3.2.2`)~~

SDL3 `3.2.6` has been merged. switched to sdl3-image `3.2.4`
