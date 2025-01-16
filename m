From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inshellisense
Date: Thu, 16 Jan 2025 13:48:12 +0000
Message-ID: <373999.c2595742223@nixpkgs.nixlore.dev>
In-Reply-To: <373999@nixpkgs.nixlore.dev>
References: <373999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373999#issuecomment-2595742223
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your kind words!

I could update unstable and fetch the latest inshellisense

```nushell
hydenix on  master [$!] on ☁️   🕙 14:40:11 ➜ sudo nix flake update nixpkgs
warning: Git tree '/home/dori/Projects/Perso/hydenix' is dirty
warning: updating lock file '/home/dori/Projects/Perso/hydenix/flake.lock':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/8f3e1f807051e32d8c95cd12b9b421623850a34d?narHash=sha256-/qlNWm/IEVVH7GfgAIyP6EsVZI6zjAx1cV5zNyrs%2BrI%3D' (2025-01-04)
  → 'github:nixos/nixpkgs/eb62e6aa39ea67e0b8018ba8ea077efe65807dc8?narHash=sha256-uQ%2BNQ0/xYU0N1CnXsa2zghgNaOPxWpMJXSUJJ9W7140%3D' (2025-01-14)

hydenix on  master [$!] on ☁️   🕙 14:45:14 ➜ sudo nixos-rebuild switch --flake .#xps13-9320
[sudo] password for dori: 
warning: Git tree '/home/dori/Projects/Perso/hydenix' is dirty
building the system configuration...
warning: Git tree '/home/dori/Projects/Perso/hydenix' is dirty
evaluation warning: dori profile: You have enabled hyprland.systemd.enable or listed plugins in hyprland.plugins but do not have any configuration in hyprland.settings or hyprland.extraConfig. This is almost certainly a mistake.
activating the configuration...
setting up /etc...
reloading user units for dori...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: home-manager-dori.service, polkit.service
the following new units were started: systemd-hostnamed.service

hydenix on  master [$!] on ☁️   took 1m27s 🕙 14:45:47 ➜ inshellisense --version
0.0.1-rc.20
```

Will remember Hydra for next time 😄
