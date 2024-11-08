From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages: Gear 24.08.2 -> 24.08.3
Date: Fri, 08 Nov 2024 10:29:04 +0000
Message-ID: <354436.rc1834106177@nixpkgs.nixlore.dev>
In-Reply-To: <354436.rc1834088157@nixpkgs.nixlore.dev>
References: <354436@nixpkgs.nixlore.dev> <354436.rc1834088157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354436#discussion_r1834106177
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -13,16 +13,16 @@ let
> [...]
> +  version = "6.8.0.2";
>  
>    src = fetchurl {
>      # https://download.qt.io/official_releases/QtForPython/shiboken6/
>      # FIXME: inconsistent version numbers in directory name and tarball?
> -    url = "mirror://qt/official_releases/QtForPython/shiboken6/PySide6-${finalAttrs.version}.0-src/pyside-setup-everywhere-src-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-XAWtOufnJ51tudyUpG6woF/Qk1NzCfdDnDhnG9clUZA=";
> +    url = "mirror://qt/official_releases/QtForPython/shiboken6/PySide6-6.8.0.2-src/pyside-setup-everywhere-src-6.8.0.tar.xz";

They are exceptionally inconsistent with naming things. At this point I've just given up and hardcoded the version instead of trying to figure out the exact algorithm, since I'm pretty sure they actually just do it manually.
