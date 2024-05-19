From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Sun, 19 May 2024 16:09:29 +0000
Message-ID: <294716.rc1606061240@nixpkgs.nixlore.dev>
In-Reply-To: <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1606061240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +   gtk3
> +   glib
> +   gsettings-desktop-schemas
> +   pkg-config
> +   wrapGAppsHook

Please rebase and replace this with wrapGAppsHook3
