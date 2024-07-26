From: "n-sweep" <n-sweep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio hangs in uninterruptible sleep since updating from 23.11
Date: Fri, 26 Jul 2024 21:19:08 +0000
Message-ID: <330149.c2253521425@nixpkgs.nixlore.dev>
In-Reply-To: <330149@nixpkgs.nixlore.dev>
References: <330149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330149#issuecomment-2253521425
X-GitHub-Login: n-sweep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the response @eclairevoyant! here's the result:

```console
n@xps λ nix-shell -p libva-utils --run vainfo
this path will be fetched (0.49 MiB download, 3.39 MiB unpacked):
  /nix/store/ppybbrla0h9sq54wars85j89iiag9xh0-libva-utils-2.21.0
copying path '/nix/store/ppybbrla0h9sq54wars85j89iiag9xh0-libva-utils-2.21.0' from 'https://cache.nixos.org'...
Trying display: wayland
Trying display: x11
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/iHD_drv_video.so
libva info: va_openDriver() returns -1
libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib32/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/i965_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```
