From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xorg.lib.libxcb-cursor
Date: Mon, 02 Dec 2024 00:27:23 +0000
Message-ID: <269138.c2510333032@nixpkgs.nixlore.dev>
In-Reply-To: <269138@nixpkgs.nixlore.dev>
References: <269138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269138#issuecomment-2510333032
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using matplotlib that installed from pip requires this

I manage to run matplotlib with these additional packages:
```
        pkgs.glib
        pkgs.zlib
        pkgs.zstd
        pkgs.libGL
        pkgs.fontconfig
        pkgs.libxkbcommon
        pkgs.freetype
        pkgs.dbus

        #xorg
        pkgs.xcb-util-cursor
        pkgs.xorg.libxcb
        pkgs.xorg.xcbutilwm
        pkgs.xorg.xcbutilimage
        pkgs.xorg.xcbutilkeysyms
        pkgs.xorg.xcbutilrenderutil
```
