From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: `cannot open display` under wayland
Date: Mon, 12 Aug 2024 07:31:12 +0000
Message-ID: <333964.c2283281204@nixpkgs.nixlore.dev>
In-Reply-To: <333964@nixpkgs.nixlore.dev>
References: <333964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333964#issuecomment-2283281204
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > runs under native wayland for me (sway) most likely it's a config error, IMO.
> 
> You seem to be right. I just set DISPLAY to 0 and ran it with sudo under `niri` and then the output was more informative:
> 
> ```
> qt.qpa.xcb: could not connect to display 0
> qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
> qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: wayland-egl, wayland, eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.
> ```
> 
> I wonder why it's trying to load xcb though and where that can be set.

seems like running under "sudo" is not the way here, pls try without it and report again.
