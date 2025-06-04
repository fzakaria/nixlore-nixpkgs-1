From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:14:27 +0000
Message-ID: <413937.c2940422275@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940422275
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[1520879.525] {Display Queue} wl_display#1.error(wp_linux_drm_syncobj_surface_v1#48, 4, "explicit sync is used, but no acquire point is set")
```
This is very strange. To me this is not a bug with gg but rather somewhere inside GTK, WebkitGTK or your Wayland compositor. Could you try another Tauri app and see if it happens there?
