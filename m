From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: fix cross compilation
Date: Thu, 19 Dec 2024 16:34:51 +0000
Message-ID: <366491.r2515502333@nixpkgs.nixlore.dev>
In-Reply-To: <366491@nixpkgs.nixlore.dev>
References: <366491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366491#pullrequestreview-2515502333
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366491`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- hyprlandPlugins.hycov

  :x: 2 packages failed to build:

- hyprlandPlugins.hy3
- hyprlandPlugins.hyprfocus

  :white_check_mark: 23 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscroller
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprshade
- hyprshade.dist
- hyprshot
- nwg-panel
- nwg-panel.dist
- waybar
- xdg-desktop-portal-hyprland

Already broken:
https://hydra.nixos.org/build/282197351
https://hydra.nixos.org/build/282192182

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
