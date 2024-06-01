From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Sat, 01 Jun 2024 16:45:02 +0000
Message-ID: <315827.c2143510290@nixpkgs.nixlore.dev>
In-Reply-To: <315827@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#issuecomment-2143510290
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fufexan perhaps also add `services.xserver.desktopManager.runXdgAutostartIfNone = true` to this?
> 
> From the [description](https://search.nixos.org/options?channel=unstable&show=services.xserver.desktopManager.runXdgAutostartIfNone&from=0&size=50&sort=relevance&type=packages&query=xdg):
> 
> > Whether to run XDG autostart files for sessions without a desktop manager (with only a window manager), these sessions usually don’t handle XDG autostart files by default.

Might make sense. Would it conflict with the HM option? It is being set to true by default in the HM module for Hyprland.
