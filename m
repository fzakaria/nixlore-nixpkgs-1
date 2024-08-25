From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to install the official IVPN Desktop app
Date: Sun, 25 Aug 2024 00:21:02 +0000
Message-ID: <337129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337129
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Neither adding `pkgs.ivpn` to `systemPackages` nor enabling the service (`services.ivpn.enable = true`) installs the iVPN desktop app.

Source:
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/tools/networking/ivpn/default.nix#L39


Ideally, enabling the service should also install the desktop app, like when using Mullvad-VPN & Mozilla-VPN:

```
services.mozillavpn.enable = true;

services.mullvad-vpn.enable = true;
services.mullvad-vpn.package = pkgs.mullvad-vpn;
```

I'm using latest NixOS 24.05 on Gnome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337129
