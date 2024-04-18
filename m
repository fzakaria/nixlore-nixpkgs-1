From: "Kyesarri" <Kyesarri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Thu, 18 Apr 2024 00:53:05 +0000
Message-ID: <304662.c2062794830@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2062794830
X-GitHub-Login: Kyesarri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found using home-manager with 

```
home-manager.users.user.wayland.windowManager.hyprland = {
          extraConfig = ''
          source = /foo/bar.conf
          '';
          };
```
allows me to have a custom config file elsewhere (in my nix git).

https://github.com/Kyesarri/nixos/blob/master/home/hypr/default.nix#L34
