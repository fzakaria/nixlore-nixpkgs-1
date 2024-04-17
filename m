From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Wed, 17 Apr 2024 19:00:43 +0000
Message-ID: <304662.c2062004495@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2062004495
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `wayland.windowManager.hyprland.package` to ask Home Manager to use Hyprland package from the official flake. 

First define it in [your flake.nix](https://github.com/JohnRTitor/nix-conf/blob/8516420ae5f63d4ed6c8d07a54e5112a45eb8442/flake.nix#L86). Then use it [like this](https://github.com/JohnRTitor/nix-conf/blob/8516420ae5f63d4ed6c8d07a54e5112a45eb8442/system/hyprland.nix#L7). (I don't use Home manager to install Hyprland though)
