From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add option to exclude fonts in GNOME
Date: Fri, 24 Nov 2023 13:20:28 +0000
Message-ID: <269636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269636
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `services.xserver.desktopManager.gnome`, there are configurables to exclude packages. Could this be extended to the fonts?

https://github.com/NixOS/nixpkgs/blob/7049e9c7a31fe70accd23ad06b69366a5280e9e5/nixos/modules/services/x11/desktop-managers/gnome.nix#L431-L436

I'm aware preferences can be set via [`fontconfig.defaultFonts`](https://github.com/tlvince/nixos-config/blob/9d33928299b33c205e7615017d7c4fda235b2342/configuration.nix#L85-L106) etc., but it'd be nice to have the option to not install them altogether.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 24.05 (Uakari), 24.05.20231122.19cbff5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269636
