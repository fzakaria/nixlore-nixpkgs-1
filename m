From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.0 -> 1.20.3
Date: Mon, 26 May 2025 13:59:52 +0000
Message-ID: <409904.rc2107417446@nixpkgs.nixlore.dev>
In-Reply-To: <409904.patch.1b2f0d579db0@nixpkgs.nixlore.dev>
References: <409904@nixpkgs.nixlore.dev> <409904.patch.1b2f0d579db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409904#discussion_r2107417446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "flatpak";
>      repo = "xdg-desktop-portal";
>      tag = finalAttrs.version;
> -    hash = "sha256-FHMa8fTr8qNEM5WptuMjMs/XOsvmFxi8pDaCrwJ3/ww=";
> +    hash = "sha256-ntTGEsk8GlXkp3i9RtF+T7jqnNdL2GVbu05d68WVTYc=";
>    };
>  
>    patches = [

With https://github.com/flatpak/xdg-desktop-portal/commit/bb37e260db3f91b93227cb559745468922ca29fd, `./nix-pkgdatadir-env.patch` is probably no longer necessary.
