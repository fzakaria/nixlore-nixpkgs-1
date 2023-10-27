From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian does not work with Electron 25 with `NIXOS_OZONE_WL`
Date: Fri, 27 Oct 2023 10:42:36 +0000
Message-ID: <263764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263764
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running unstable with `NIXOS_OZONE_WL`, Obsidian 1.4.16 displays an invisible window for a few seconds and then crashes.

This is related to the switch to Electron 25.
Overriding it with electron_24 makes it launch just fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run nixos-unstable with Wayland and `NIXOS_OZONE_WL=1`
2. Try to launch Obsidian

### Expected behavior
It should show the window and work like with electron 24.

### Screenshots
Can't screenshot something that show anything.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@claudiiii (bumped obsidian to electron 25)

Unsure who else..

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231025.f77757f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263764
