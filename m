From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Wed, 26 Mar 2025 13:20:23 +0000
Message-ID: <389933.rc2014130657@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc2014071421@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc2014071421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r2014130657
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  cairo,
> +  pango,
> +  libxkbcommon,
> +  glib,
> +  pipewire,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {

Sorry but i just used [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix) as comparingly.
And in that package it was fine,
So may i ask what exactly is the problem for this?
