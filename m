From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.17.0 -> 0.17.1
Date: Tue, 02 Jan 2024 19:16:05 +0000
Message-ID: <276322.r1800891854@nixpkgs.nixlore.dev>
In-Reply-To: <276322@nixpkgs.nixlore.dev>
References: <276322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276322#pullrequestreview-1800891854
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 276322` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.qtile-extras
- python310Packages.qtile-extras.dist
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist

  54 packages built:

- bottles
- bottles-unwrapped
- cage
- cagebreak
- dwl
- dwl.man
- gamescope
- gamescope.lib
- grimblast
- hdrop
- hikari
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.hy3
- hyprpicker
- hyprshot
- labwc
- labwc.man
- nwg-panel
- nwg-panel.dist
- phoc
- python310Packages.pywlroots
- python310Packages.pywlroots.dist
- python310Packages.qtile
- python310Packages.qtile.dist
- python311Packages.pywlroots
- python311Packages.pywlroots.dist
- python311Packages.qtile
- python311Packages.qtile.dist
- qtile
- river
- river.man
- rivercarro
- sway
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- tinywl
- waybar
- waybox
- wayfire
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wio
- wlprop
- wlroots (wlroots_0_17)
- wlroots.examples (wlroots_0_17.examples)
- wlroots_0_15
- wlroots_0_15.examples
- wlroots_0_16
- wlroots_0_16.examples
- xdg-desktop-portal-hyprland

---

Result of `nixpkgs-review pr 276322` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.qtile-extras
- python310Packages.qtile-extras.dist
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist

  56 packages built:

- bottles
- bottles-unwrapped
- cage
- cagebreak
- dwl
- dwl.man
- gamescope
- gamescope.lib
- grimblast
- hdrop
- hikari
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.hy3
- hyprpicker
- hyprshot
- labwc
- labwc.man
- nwg-panel
- nwg-panel.dist
- phoc
- python310Packages.pywlroots
- python310Packages.pywlroots.dist
- python310Packages.qtile
- python310Packages.qtile.dist
- python311Packages.pywlroots
- python311Packages.pywlroots.dist
- python311Packages.qtile
- python311Packages.qtile.dist
- qtile
- river
- river.man
- rivercarro
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- tinywl
- waybar
- waybox
- wayfire
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wio
- wlprop
- wlroots (wlroots_0_17)
- wlroots.examples (wlroots_0_17.examples)
- wlroots_0_15
- wlroots_0_15.examples
- wlroots_0_16
- wlroots_0_16.examples
- xdg-desktop-portal-hyprland

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
