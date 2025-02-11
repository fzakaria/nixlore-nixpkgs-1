From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Tue, 11 Feb 2025 23:16:45 +0000
Message-ID: <381281.c2652276222@nixpkgs.nixlore.dev>
In-Reply-To: <381281@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#issuecomment-2652276222
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, it doesn't consume all the memory!

Running the test I see this:

```
QSG_RENDER_LOOP is
XDG_CURRENT_DESKTOP = ;  DESKTOP_SESSION = ; XDG_SESSION_TYPE =
ls: cannot access '/usr/share/xdg-desktop-portal/portals/': No such file or directory
sh: pipewire: not found
[xdg-desktop-portal info]:
   can not find 'xdg-desktop-portal' command
   can not find 'xdg-desktop-portal-gnome' command
   can not find 'xdg-desktop-portal-kde' command
   can not find 'xdg-desktop-portal-gtk' command
   can not find 'xdg-desktop-portal-hyprland' command
   can not find 'xdg-desktop-portal-lxqt' command
   can not find 'xdg-desktop-portal-wlr' command
   can not find 'xdg-desktop-portal-xapp' command
[portal info] :
[pipewire info] :
```

Can this be fixed with some more wrappers?
