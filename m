From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Thu, 03 Oct 2024 16:06:55 +0000
Message-ID: <346189.c2391797898@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391797898
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ```shell
> DISPLAY=:0 NIXOS_OZONE_WL= WAYLAND_DISPLAY= nix run github:nixos/nixpkgs/refs/pull/346189/merge#wire-desktop
> ```
> so this works perfectly fine for me.

Well this could be a me specific/Hyprland issue with XWayland.

Could @1e-1xer or any X user confirm that it works so I can merge this?
