From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1Password segfaults on startup
Date: Fri, 27 Oct 2023 23:24:29 +0000
Message-ID: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ditto. It just crashes for some reason, with no relevant logs emitted even with `--log trace`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `_1password-gui`
2. Run `1password`
3. Crash!

### Expected behavior
1Password shouldn't crash.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/22406910/da1e7a08-6d98-43b2-8f7b-86ce63a6ff2c)

### Additional context
I didn't run into this issue when I was still using KDE Plasma — it only popped up after I switched to Hyprland. Could that be part of the issue?

### Notify maintainers
@timstott @savannidgerinel @amaxine @SebTM

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263863
