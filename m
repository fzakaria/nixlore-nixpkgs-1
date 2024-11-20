From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 14:51:38 +0000
Message-ID: <357464.c2488791694@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2488791694
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no custom systemd services. I have 
```
programs.sway.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
services.displayManager.sddm.enable = true;
```
when I boot I get an sddm login screen. At the bottom I can pick between sway (wayland) and kde (x11) and kde (wayland). I pick sway (wayland) and login to get sway.
