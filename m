From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx-gui: init at 0.1.1
Date: Mon, 19 Feb 2024 22:48:00 +0000
Message-ID: <289576.rc1495067998@nixpkgs.nixlore.dev>
In-Reply-To: <289576.rc1493822027@nixpkgs.nixlore.dev>
References: <289576@nixpkgs.nixlore.dev> <289576.rc1493822027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289576#discussion_r1495067998
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    gettext
> +    gobject-introspection
> +    libadwaita
> +    meson
> +    ninja
> +    pkg-config
> +    python3Packages.pygobject3
> +    wrapGAppsHook4

Thanks, have amended. I think that is correct now. The only dep which could be moved to `buildinputs` was `libadwaita`.
