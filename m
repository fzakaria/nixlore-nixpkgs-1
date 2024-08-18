From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.displayManager.defaultSession does not work with gdm when using hyprland or sway
Date: Sun, 18 Aug 2024 22:53:53 +0000
Message-ID: <334404.c2295423801@nixpkgs.nixlore.dev>
In-Reply-To: <334404@nixpkgs.nixlore.dev>
References: <334404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334404#issuecomment-2295423801
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it starts Hyprland (as I want), but then after a few seconds it somehow gets replaced by gnome (which I don't want).

```
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  services.displayManager.defaultSession = "hyprland";
```
