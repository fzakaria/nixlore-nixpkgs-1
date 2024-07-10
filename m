From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update, fix the patches
Date: Wed, 10 Jul 2024 04:51:53 +0000
Message-ID: <325257.c2219547976@nixpkgs.nixlore.dev>
In-Reply-To: <325257@nixpkgs.nixlore.dev>
References: <325257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325257#issuecomment-2219547976
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325257` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  88 packages built:

- gnomeExtensions.airpod-battery-monitor
- gnomeExtensions.alternate-menu-for-hplip2
- gnomeExtensions.autohide-battery
- gnomeExtensions.battery-health-charging
- gnomeExtensions.battery-time
- gnomeExtensions.bluetooth-battery-meter
- gnomeExtensions.bluetooth-quick-connect
- gnomeExtensions.bring-out-submenu-of-power-offlogout-button
- gnomeExtensions.control-monitor-brightness-and-volume-with-ddcutil
- gnomeExtensions.crazy-internet-speed-meter
- gnomeExtensions.custom-command-list
- gnomeExtensions.custom-command-toggle
- gnomeExtensions.custom-osd
- gnomeExtensions.day-progress
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.dev-container-manager
- gnomeExtensions.disconnect-wifi
- gnomeExtensions.dock-unroll
- gnomeExtensions.downfall
- gnomeExtensions.easyeffects-preset-selector
- gnomeExtensions.emoji-copy
- gnomeExtensions.focus-follows-workspace
- gnomeExtensions.forge
- gnomeExtensions.fuzzy-clock-3
- gnomeExtensions.fw-fanctrl
- gnomeExtensions.gamemode-shell-extension
- gnomeExtensions.github-actions
- gnomeExtensions.gjs-osk
- gnomeExtensions.gmeet
- gnomeExtensions.gnome-hdate
- gnomeExtensions.gpu-supergfxctl-switch
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnomeExtensions.happy-appy-hotkey
- gnomeExtensions.highlight-focus
- gnomeExtensions.improved-workspace-indicator
- gnomeExtensions.iso-clock
- gnomeExtensions.just-perfection
- gnomeExtensions.language-switch-button
- gnomeExtensions.lock-keys
- gnomeExtensions.logo-activities
- gnomeExtensions.logo-menu
- gnomeExtensions.lomotion
- gnomeExtensions.luminus-desktop
- gnomeExtensions.luminus-shell
- gnomeExtensions.luminus-shell-y
- gnomeExtensions.move-to-next-screen
- gnomeExtensions.mpris-label
- gnomeExtensions.mythtv
- gnomeExtensions.network-stats
- gnomeExtensions.new-workspace-shortcut
- gnomeExtensions.nordvpn-quick-toggle
- gnomeExtensions.notifications-alert-on-user-menu
- gnomeExtensions.open-bar
- gnomeExtensions.openweather-refined
- gnomeExtensions.paperwm
- gnomeExtensions.persian-calendar
- gnomeExtensions.pin-it
- gnomeExtensions.ping
- gnomeExtensions.printers
- gnomeExtensions.quarter-windows
- gnomeExtensions.quick-settings-audio-panel
- gnomeExtensions.ram_sens
- gnomeExtensions.reading-strip
- gnomeExtensions.recent-items
- gnomeExtensions.rectangle
- gnomeExtensions.respect-do-not-disturb
- gnomeExtensions.rezmon
- gnomeExtensions.rounded-window-corners-reborn
- gnomeExtensions.run-android-emulators
- gnomeExtensions.server-status-indicator
- gnomeExtensions.show-desktop-applet
- gnomeExtensions.signal-shell
- gnomeExtensions.sticky-notes-integration
- gnomeExtensions.switch-workspaces-on-active-monitor
- gnomeExtensions.tiling-shell
- gnomeExtensions.toggle-headphone
- gnomeExtensions.top-panel-note
- gnomeExtensions.tophat
- gnomeExtensions.touch-x
- gnomeExtensions.trainfi
- gnomeExtensions.unmess
- gnomeExtensions.useless-gaps
- gnomeExtensions.vertical-workspaces
- gnomeExtensions.vitals
- gnomeExtensions.vscode-search-provider
- gnomeExtensions.wikiart-wallpaper
- gnomeExtensions.wireless-hid
- gnomeExtensions.xwayland-indicator

---

added/updated/removed
18 packages added:
gnomeExtensions.disconnect-wifi (init at 33) gnomeExtensions.dock-unroll (init at 4) gnomeExtensions.fuzzy-clock-3 (init at 2) gnomeExtensions.gamemode-shell-extension (init at 10) gnomeExtensions.iso-clock (init at 1) gnomeExtensions.language-switch-button (init at 2) gnomeExtensions.nordvpn-quick-toggle (init at 2) gnomeExtensions.pin-it (init at 12) gnomeExtensions.ram_sens (init at 3) gnomeExtensions.respect-do-not-disturb (init at 3) gnomeExtensions.rounded-window-corners-reborn (init at 2) gnomeExtensions.show-desktop-applet (init at 7) gnomeExtensions.sticky-notes-integration (init at 2) gnomeExtensions.tiling-shell (init at 18) gnomeExtensions.toggle-headphone (init at 3) gnomeExtensions.top-panel-note (init at 2) gnomeExtensions.trainfi (init at 2) gnomeExtensions.wikiart-wallpaper (init at 6)

70 packages updated:
gnomeExtensions.airpod-battery-monitor (10 → 14) gnomeExtensions.alternate-menu-for-hplip2 (35 → 36) gnomeExtensions.autohide-battery (51 → 52) gnomeExtensions.battery-health-charging (61 → 63) gnomeExtensions.battery-time (17 → 18) gnomeExtensions.bluetooth-battery-meter (14 → 18) gnomeExtensions.bluetooth-quick-connect (48 → 50) gnomeExtensions.bring-out-submenu-of-power-offlogout-button (54 → 56) gnomeExtensions.control-monitor-brightness-and-volume-with-ddcutil (5 → 7) gnomeExtensions.crazy-internet-speed-meter (10 → 13) gnomeExtensions.custom-command-list (1 → 3) gnomeExtensions.custom-command-toggle (3 → 6) gnomeExtensions.custom-osd (26 → 28) gnomeExtensions.day-progress (9 → 11) gnomeExtensions.desktop-icons-ng-ding (68 → 69) gnomeExtensions.dev-container-manager (23 → 27) gnomeExtensions.downfall (37 → 38) gnomeExtensions.easyeffects-preset-selector (21 → 22) gnomeExtensions.emoji-copy (21 → 23) gnomeExtensions.focus-follows-workspace (9 → 10) gnomeExtensions.forge (80 → 83) gnomeExtensions.fw-fanctrl (4 → 6) gnomeExtensions.github-actions (142 → 146) gnomeExtensions.gjs-osk (10 → 18) gnomeExtensions.gmeet (10 → 13) gnomeExtensions.gnome-hdate (28 → 29) gnomeExtensions.gpu-supergfxctl-switch (3 → 8) gnomeExtensions.gtk4-desktop-icons-ng-ding (79 → 81) gnomeExtensions.happy-appy-hotkey (8 → 9) gnomeExtensions.highlight-focus (11 → 12) gnomeExtensions.improved-workspace-indicator (20 → 23) gnomeExtensions.just-perfection (28 → 29) gnomeExtensions.lock-keys (57 → 58) gnomeExtensions.logo-activities (11 → 16) gnomeExtensions.logo-menu (30 → 32) gnomeExtensions.lomotion (2 → 3) gnomeExtensions.luminus-desktop (7 → 10) gnomeExtensions.luminus-shell (6 → 8) gnomeExtensions.luminus-shell-y (6 → 9) gnomeExtensions.move-to-next-screen (1 → 2) gnomeExtensions.mpris-label (30 → 32) gnomeExtensions.mythtv (16 → 17) gnomeExtensions.network-stats (20 → 24) gnomeExtensions.new-workspace-shortcut (17 → 19) gnomeExtensions.notifications-alert-on-user-menu (50 → 51) gnomeExtensions.open-bar (30 → 36) gnomeExtensions.openweather-refined (14 → 17) gnomeExtensions.paperwm (112 → 118) gnomeExtensions.persian-calendar (112 → 114) gnomeExtensions.ping (3 → 4) gnomeExtensions.printers (25 → 26) gnomeExtensions.quarter-windows (11 → 12) gnomeExtensions.quick-settings-audio-panel (53 → 57) gnomeExtensions.reading-strip (30 → 32) gnomeExtensions.recent-items (27 → 23) gnomeExtensions.rectangle (18 → 21) gnomeExtensions.rezmon (11 → 16) gnomeExtensions.run-android-emulators (2 → 3) gnomeExtensions.server-status-indicator (23 → 26) gnomeExtensions.signal-shell (7 → 10) gnomeExtensions.switch-workspaces-on-active-monitor (15 → 20) gnome-shell-extension-tophat gnomeExtensions.touch-x (7 → 9) gnomeExtensions.unmess (8 → 9) gnomeExtensions.useless-gaps (16 → 17) gnomeExtensions.vertical-workspaces (62 → 65) gnomeExtensions.vitals (67 → 68) gnomeExtensions.vscode-search-provider (7 → 10) gnomeExtensions.wireless-hid (17 → 18) gnomeExtensions.xwayland-indicator (2 → 3)

1 package removed:
gnome-shell-extension-admission (†10)
