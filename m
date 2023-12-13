From: "Gabryx64" <Gabryx64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Window Maker visual bugs
Date: Wed, 13 Dec 2023 13:19:16 +0000
Message-ID: <273971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273971
X-GitHub-Login: Gabryx64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When started, the workspace button's background is a solid gray panel without the icon, the dock icon is a black square.
After restarting Window Maker from the button in the menu, both icons become the color of the square of the wallpaper behind the dock icon.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Window Maker.

### Expected behavior
The squares should have icons and be the color of the gradient of the other icons.

### Screenshots
#### Before Window Maker restart:
![bug1](https://github.com/NixOS/nixpkgs/assets/67575864/817d4371-4a27-4bc5-9fad-dc2efe216e99)
#### After Window Maker restart:
![bug0](https://github.com/NixOS/nixpkgs/assets/67575864/11aab034-b118-4295-883a-18ecc94c0971)

### Additional context
When I first switched to nixos-unstable this didn't happen, but after a day or so this bug appeared.

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(gabry): `""`
 - channels(root): `"nix-snapd, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273971
