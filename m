From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.5.05 -> 1.5.06
Date: Sat, 13 Apr 2024 19:43:37 +0000
Message-ID: <301570.c2053741457@nixpkgs.nixlore.dev>
In-Reply-To: <301570@nixpkgs.nixlore.dev>
References: <301570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301570#issuecomment-2053741457
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not run for me. On KDE Plasma running under X I get the following

```
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p lightburn --run LightBurn
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
```

Does lightburn maybe link an older/different version of xcb, or what is going on ?
