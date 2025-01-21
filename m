From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use screen capture with wayland KDE
Date: Tue, 21 Jan 2025 16:32:09 +0000
Message-ID: <375421.c2605210413@nixpkgs.nixlore.dev>
In-Reply-To: <375421@nixpkgs.nixlore.dev>
References: <375421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375421#issuecomment-2605210413
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tagged my attempt at using kde wayland again here https://github.com/asosnovsky/nixos-setup/tree/kde-test-2025.01.25

these are main relevant files
https://github.com/asosnovsky/nixos-setup/blob/kde-test-2025.01.25/hosts/fwbook.nix
https://github.com/asosnovsky/nixos-setup/blob/kde-test-2025.01.25/modules/nixos/desktop/kde.nix
https://github.com/asosnovsky/nixos-setup/blob/kde-test-2025.01.25/modules/nixos/desktop/wayland.nix
https://github.com/asosnovsky/nixos-setup/blob/kde-test-2025.01.25/modules/nixos/common/hardware/pipewire.nix

Still an issue

```
Jan 21 11:26:20 fwbook wpa_supplicant[2809]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-32 noise=9999 txrate=720600
Jan 21 11:26:21 fwbook tailscaled[2199]: logtail: upload succeeded after 1 failures and 35s
Jan 21 11:26:21 fwbook obs[4383]: info: PipeWire initialized
Jan 21 11:26:21 fwbook xdg-desktop-portal-kde[3530]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
Jan 21 11:26:21 fwbook obs[4383]: warning: [pipewire] Failed to create session, denied or cancelled by user
Jan 21 11:26:21 fwbook kded6[3385]: Registering ":1.64/StatusNotifierItem" to system tray
Jan 21 11:26:21 fwbook kded6[3385]: Service  ":1.64" unregistered
Jan 21 11:26:23 fwbook wpa_supplicant[2809]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-33 noise=9999 txrate=720600
Jan 21 11:26:23 fwbook obs[4383]: info: PipeWire initialized
Jan 21 11:26:23 fwbook xdg-desktop-portal-kde[3530]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
Jan 21 11:26:23 fwbook obs[4383]: warning: [pipewire] Failed to create session, denied or cancelled by user
Jan 21 11:26:23 fwbook kded6[3385]: Registering ":1.65/StatusNotifierItem" to system tray
Jan 21 11:26:23 fwbook kded6[3385]: Service  ":1.65" unregistered
Jan 21 11:26:24 fwbook obs[4383]: info: PipeWire initialized
Jan 21 11:26:24 fwbook xdg-desktop-portal-kde[3530]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
Jan 21 11:26:24 fwbook obs[4383]: warning: [pipewire] Failed to create session, denied or cancelled by user
Jan 21 11:26:24 fwbook kded6[3385]: Registering ":1.66/StatusNotifierItem" to system tray
Jan 21 11:26:24 fwbook kded6[3385]: Service  ":1.66" unregistered
```
