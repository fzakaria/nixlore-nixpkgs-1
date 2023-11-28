From: "lo-yak" <lo-yak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backintime doesn't show an icon tray like it should on plasma
Date: Tue, 28 Nov 2023 20:49:37 +0000
Message-ID: <270731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270731
X-GitHub-Login: lo-yak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title says, backintime, at least on Plasma, should have a tray icon when it's creating a snapshot.
But for some reason it doesn't.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Schedule a backup on backintime.
2. Close backintime.
3. Observe that the tray icon is missing.

### Expected behavior
When it's taking a snapshot, there should be a tray icon.

### Notify maintainers
The package appears to be currently unmantained (?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05pre552293.5a09cb4b393d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270731
