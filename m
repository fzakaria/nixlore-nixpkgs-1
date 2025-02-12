From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Wed, 12 Feb 2025 03:28:42 +0000
Message-ID: <379807.c2652574659@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2652574659
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. I use this program quite a bit so I'm happy to do it. If you're able, give the PR a spin just to make sure I didn't break anything while cleaning up a few more libraries. It all looks good on my end except for the `nvidia-offload` issue I mentioned earlier.

The mouse cursor theme is a weird one. I've got these environment variables set on my system:

```
QT_QPA_PLATFORM=wayland;xcb;
QT_QPA_PLATFORMTHEME=qt5ct;
QT_AUTO_SCALE_SCREEN_FACTOR,1
QT_WAYLAND_DISABLE_WINDOWDECORATION,1
```
and at least one of them was to fix the size of the mouse while it was hovering inside the application window. Some may not apply, but maybe one of those will do something helpful.

`flatpak run` also prints those `libGL` messages so I think they're fine.
