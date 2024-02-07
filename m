From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 07 Feb 2024 20:27:24 +0000
Message-ID: <277531.rc1482049643@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477365679@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477365679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1482049643
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonOption "sd-bus-provider" "libsystemd")
> +  ];
> +

Nix tells me, when building, that `--replace-fail` is not a valid option?
