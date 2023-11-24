From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wio: init at unstable-2023-05-28
Date: Fri, 24 Nov 2023 18:06:44 +0000
Message-ID: <268858.rc1404572951@nixpkgs.nixlore.dev>
In-Reply-To: <268858.patch.36aa15cc6120@nixpkgs.nixlore.dev>
References: <268858@nixpkgs.nixlore.dev> <268858.patch.36aa15cc6120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268858#discussion_r1404572951
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wio/package.nix b/pkgs/by-name/wi/wio/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +, meson
> +, ninja
> +, pkg-config
> +, udev
> +, unstableGitUpdater
> +, wayland
> +, wayland-protocols
> +, wlroots

should use `wlroots_0_16`

https://github.com/NixOS/nixpkgs/pull/269359  will break it
