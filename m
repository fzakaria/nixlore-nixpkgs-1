From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Thu, 27 Jun 2024 11:39:18 +0000
Message-ID: <322461.rc1656978933@nixpkgs.nixlore.dev>
In-Reply-To: <322461.rc1656967979@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.rc1656967979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1656978933
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  # Depends: libgtk-3-0, libnotify4, libnss3, libxss1, libxtst6, xdg-utils, libatspi2.0-0, libuuid1, libsecret-1-0

Actually, the list here is base on the unpack of deb files in control.tar.xz, which is basically the extra info i provide in PR.

I not sure if i should contains it in package. So i just replace it or comment there is a kind of depends list at control.tar.xz?
```
Package: eudic
Version: 13.5.2
Installed-Size: 155980
Priority: extra
Section: application
License: unknown
Vendor: EUSOFT<help@eudic.net>
Architecture: amd64
Maintainer: EUSOFT<help@eudic.net>
Depends: libgtk-3-0, libnotify4, libnss3, libxss1, libxtst6, xdg-utils, libatspi2.0-0, libuuid1, libsecret-1-0
Homepage: https://www.eudic.net
Description: 欧路软件
```
