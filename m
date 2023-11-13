From: "kacperwyczawski" <kacperwyczawski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icons in `gnome-text-editor` package don't display
Date: Mon, 13 Nov 2023 19:25:10 +0000
Message-ID: <267277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267277
X-GitHub-Login: kacperwyczawski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Icons, like *New tab* or *View options* do not display, unless package `gnome.adwaita-icon-theme` is installed. Probably it's a missing dependency.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `gnome-text-editor`
2. Run it
3. Icons don't display
4. Install `gnome.adwaita-icon-theme`
5. Icons display

### Expected behavior
Icons should work

### Screenshots

Before installing `gnome.adwaita-icon-theme`:
![before](https://github.com/NixOS/nixpkgs/assets/97523625/5b999c67-81ae-4ab3-ad5b-63f70d250be0)

After:
![after](https://github.com/NixOS/nixpkgs/assets/97523625/1207d58f-4e2d-43ed-b0b4-1f09ffce2ecb)

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixpkgs-23.05"`
 - channels(kacper): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267277
