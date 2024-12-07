From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Sat, 07 Dec 2024 06:43:22 +0000
Message-ID: <288641.c2524972405@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-2524972405
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also an issue with other apps that use WebKitGTK, namely `gg-jj`. The `WEBKIT_DISABLE_COMPOSITING_MODE=1` workaround worked for me on Nvidia driver `565.77` and GNOME X11.

Without it, I see messages like this:
```
Failed to create GBM buffer of size 1280x693: Invalid argument
```
