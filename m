From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: switch to PipeWire and remove PulseAudio default
Date: Sat, 06 Jul 2024 09:54:19 +0000
Message-ID: <325003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325003
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e7e44e00ee9a4a1a39bf43b2515c31ef05f62209/nixos/modules/services/x11/desktop-managers/gnome.nix#L258

Per [this guide](https://nixos.wiki/wiki/PipeWire#Controlling_the_ALSA_devices) NixOS is on PipeWire now. No reason for gnome to keep using pulse.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325003
