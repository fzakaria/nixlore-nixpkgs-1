From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: 0.75.2 -> 0.76.3
Date: Sat, 14 Jun 2025 19:35:16 +0000
Message-ID: <414071.rc2147228340@nixpkgs.nixlore.dev>
In-Reply-To: <414071.patch.884c0201e754@nixpkgs.nixlore.dev>
References: <414071@nixpkgs.nixlore.dev> <414071.patch.884c0201e754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414071#discussion_r2147228340
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zim/package.nix b/pkgs/by-name/zi/zim/package.nix
> @@ -16,33 +16,37 @@
> [...]
>    ];
> -  nativeBuildInputs = [
> -    gobject-introspection
> -    wrapGAppsHook3
> -  ];
>  
> -  dontWrapGApps = true;
> +  # RuntimeError: could not create GtkClipboard object

Does running the checks with `xvfb-run` solve this?
