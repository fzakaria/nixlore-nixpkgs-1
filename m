From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-remote-desktop: re-enable tests
Date: Wed, 03 Jul 2024 16:37:28 +0000
Message-ID: <324361.rc1664475226@nixpkgs.nixlore.dev>
In-Reply-To: <324361@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361#discussion_r1664475226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
> @@ -20,12 +20,18 @@
>  , libopus
>  , libxkbcommon
>  , gdk-pixbuf
> +, cmake

Are you sure `cmake` is needed? Meson supports it for finding dependencies but typically, `pkg-config` will be sufficient. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md> for more info.
