From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csmash: init at 0.6.6
Date: Sun, 17 Nov 2024 16:12:27 +0000
Message-ID: <268627.rc1845511841@nixpkgs.nixlore.dev>
In-Reply-To: <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
References: <268627@nixpkgs.nixlore.dev> <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268627#discussion_r1845511841
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csmash/package.nix b/pkgs/by-name/cs/csmash/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    SDL_mixer
> +    gtk2
> +    libintl
> +  ];
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://ftp5.gwdg.de/pub/linux/gentoo/gentoo-portage/games-simulation/cannonsmash/files/cannonsmash-${finalAttrs.version}-gcc41.patch";

Please add a comment explaining the patch. And don't use the version as a varaible in the patch URL.
