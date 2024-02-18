From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx-gui: init at 0.1.1
Date: Sun, 18 Feb 2024 18:35:37 +0000
Message-ID: <289576.rc1493822027@nixpkgs.nixlore.dev>
In-Reply-To: <289576.patch.6c0be8466e8f@nixpkgs.nixlore.dev>
References: <289576@nixpkgs.nixlore.dev> <289576.patch.6c0be8466e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289576#discussion_r1493822027
X-GitHub-Login: NickCao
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

Some of these shall be `buildInputs`. You may set `strictDeps` to make sure of that.
