From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archlinux-logout: init at 24.04-01
Date: Mon, 08 Sep 2025 21:25:04 +0000
Message-ID: <412499.rc2331415060@nixpkgs.nixlore.dev>
In-Reply-To: <412499.patch.9b426db3a6fc@nixpkgs.nixlore.dev>
References: <412499@nixpkgs.nixlore.dev> <412499.patch.9b426db3a6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412499#discussion_r2331415060
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archlinux-logout/package.nix b/pkgs/by-name/ar/archlinux-logout/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    bash

This should always be in the buildInputs I believe
