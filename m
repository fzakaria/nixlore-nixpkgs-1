From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xloadimage: fix patch application
Date: Tue, 15 Jul 2025 16:31:01 +0000
Message-ID: <425187.rc2207982998@nixpkgs.nixlore.dev>
In-Reply-To: <425187.patch.ac000d58a621@nixpkgs.nixlore.dev>
References: <425187@nixpkgs.nixlore.dev> <425187.patch.ac000d58a621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425187#discussion_r2207982998
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xloadimage/package.nix b/pkgs/by-name/xl/xloadimage/package.nix
> @@ -20,21 +21,56 @@ assert withPngSupport -> libpng != null;
> [...]
> +    "${debian_patches}/patches/26_uufilter-implicit-declaration.patch"
> +    "${debian_patches}/patches/27_shrink-should-not-zoom-upwards.patch"
> +    "${debian_patches}/patches/28_correct-scaling-fullscreen.patch"
> +    "${debian_patches}/patches/29_fix-manpage-hyphens.patch"
> +    "${debian_patches}/patches/30_libtiff5.patch"
> +    "${debian_patches}/patches/31_reproducible-build.patch"
> +    "${debian_patches}/patches/32_fix-spelling.patch"
> +  ];

See https://github.com/NixOS/nixpkgs/commit/11787cb5bd08 for a way to avoid this. I like it a lot better. What do you think?
