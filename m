From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Thu, 08 Feb 2024 09:58:19 +0000
Message-ID: <277531.rc1482705120@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477365679@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477365679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1482705120
X-GitHub-Login: jtojnar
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

Might need to rebase onto newer revision of Nixpkgs. It was only introduced recently: https://github.com/NixOS/nixpkgs/pull/260776
