From: "HPsaucii" <HPsaucii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.protonvpn-gui missing run dependency pkgs.networkmanagerapplet
Date: Sun, 10 Mar 2024 14:43:24 +0000
Message-ID: <294750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294750
X-GitHub-Login: HPsaucii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Without nm-applet running in the background, protonvpn-gui returns an authentication error


### Steps to reproduce
install protonvpn-gui and attempt to connect, then the authentication error is thrown

## Technical details
install nm-applet, and attempt the above, and no error is thrown and it connects successfully 

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240215.a4d4fe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294750
