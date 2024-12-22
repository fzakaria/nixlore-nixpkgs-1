From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Sun, 22 Dec 2024 07:55:11 +0000
Message-ID: <348171.c2558366754@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2558366754
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure I just hit this as well...
```
       > /nix/store/dxw3gizkkrilaljnpyqyb2bk09rd33ha-libdrm-2.4.123-dev/include/xf86drm.h:40:10: fatal error: drm.h: No such file or directory
       >    40 | #include <drm.h>
       >       |          ^~~~~~~
```
I'll try to do an overlay of libdrm with your `postInstall` step, thanks for sharing that @CorbinWunderlich... :beers:
