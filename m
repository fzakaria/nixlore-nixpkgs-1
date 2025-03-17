From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babl: 0.1.110 -> 0.1.112
Date: Mon, 17 Mar 2025 17:48:45 +0000
Message-ID: <390718.rc1999330686@nixpkgs.nixlore.dev>
In-Reply-To: <390718.patch.2ae8d9c5f34e@nixpkgs.nixlore.dev>
References: <390718@nixpkgs.nixlore.dev> <390718.patch.2ae8d9c5f34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390718#discussion_r1999330686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
> @@ -1,53 +1,63 @@
> [...]
>      ./dev-prefix.patch
>    ];
>  
>    nativeBuildInputs = [
> +    git
> +    gi-docgen
> +    gobject-introspection
> +    librsvg

This is only used for stuff that is not installed so including it is pointless: https://github.com/GNOME/babl/blob/fd1d3105d1d58971a0c11c328afaa5e9a9831d51/docs/graphics/meson.build#L38
