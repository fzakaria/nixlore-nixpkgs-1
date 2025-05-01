From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 19:02:55 +0000
Message-ID: <374302.rc2070670789@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070508852@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070508852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070670789
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +# single combination to be build by hydra
> +{
> +  lib,
> +  budgie-desktop,
> +  fetchFromGitLab,
> +  glib,
> +  gobject-introspection,
> +  gtk2,

It doesn't build

ERROR: Dependency "gtk+-2.0" not found, tried pkgconfig
