From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 22:41:08 +0000
Message-ID: <286341.rc1477469356@nixpkgs.nixlore.dev>
In-Reply-To: <286341.rc1477431494@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev> <286341.rc1477431494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#discussion_r1477469356
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -90,6 +92,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "-DENABLE_VULKAN=NO"
> +    "-DENABLE_WAYLAND=NO"
> +    "-DENABLE_X11=NO"
> +    "-DENABLE_XCB=NO"
> +    "-DENABLE_XCB_RANDR=NO"
> +    "-DENABLE_XFCONF=NO"
> +    "-DENABLE_XFCONF=NO"
> +    "-DENABLE_XRANDR=NO"

Thanks, fixed.

> P.S.: why xfconf appeared two times?

Typo.

> P.P.S.: why Wayland support depends on X11?

Fixed.
