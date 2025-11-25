From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Tue, 25 Nov 2025 10:04:26 +0000
Message-ID: <415884.rc2559370871@nixpkgs.nixlore.dev>
In-Reply-To: <415884.patch.9a5911842896@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev> <415884.patch.9a5911842896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#discussion_r2559370871
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    ninja
> +    pkg-config
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    appstream
> +    flatpak

Add `glib-networking`, it's needed for non-gnome users
