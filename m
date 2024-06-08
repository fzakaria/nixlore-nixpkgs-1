From: "wxlyyy" <wxlyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Sat, 08 Jun 2024 16:04:45 +0000
Message-ID: <315827.c2156087810@nixpkgs.nixlore.dev>
In-Reply-To: <315827@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#issuecomment-2156087810
X-GitHub-Login: wxlyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.flatpak.enable = true;
```
       error:
       Failed assertions:
       - To use Flatpak you must enable XDG Desktop Portals with xdg.portal.enable.
```
