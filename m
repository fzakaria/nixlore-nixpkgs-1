From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Fri, 11 Oct 2024 21:47:06 +0000
Message-ID: <347984.c2408161660@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2408161660
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon trying to run 
```
sudo NIXPKGS_ALLOW_UNFREE=1 nix run github:gepbird/nixpkgs/xp-pen-init#xp-pen-artist-pro-14-gen-2-driver --impure --extra-experimental-features nix-command --extra-experimental-features flakes
```
on my Arch system with nix I got this,
```
Authorization required, but no authorization protocol specified

qt.qpa.xcb: could not connect to display :1
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

[1]    5439 IOT instruction  sudo NIXPKGS_ALLOW_UNFREE=1 nix run  --impure --extra-experimental-features  
```
Am I missing something obvious?
