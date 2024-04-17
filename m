From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Wed, 17 Apr 2024 05:03:15 +0000
Message-ID: <304662.c2060356764@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2060356764
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hyprctl version` gives me v0.38.1 - I'm using hyprland using `wayland.windowManager.hyprland.enable` on home-manager.

Can you try with the latest flake?
I can't reproduce with 39.1.
![image](https://github.com/NixOS/nixpkgs/assets/50095635/c4a8ebc3-6596-4257-bcb7-4af4a4e2465d)

The above screenshot is of kitty itself.
