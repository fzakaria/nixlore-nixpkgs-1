From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sat, 01 Mar 2025 03:30:40 +0000
Message-ID: <381224.rc1976256260@nixpkgs.nixlore.dev>
In-Reply-To: <381224.patch.61342e9a5cb1@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.patch.61342e9a5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976256260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -762,6 +762,7 @@ mapAliases {
>    libgme = game-music-emu; # Added 2022-07-20
>    libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22
>    libgpgerror = throw "'libgpgerror' has been renamed to/replaced by 'libgpg-error'"; # Converted to throw 2024-10-17
> +  libguestfs-appliance = throw "'libguestfs-appliance' has been renamed to 'libguestfs-appliance-fedora-bin'; also consider using 'libguestfs-appliance-debian' instead";

Renames usually are not throws in the beginning to allow a smoother migration.
