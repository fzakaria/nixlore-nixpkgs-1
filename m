From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME's Search Result for Settings app is broken
Date: Tue, 17 Oct 2023 18:00:14 +0000
Message-ID: <261679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261679
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GNOME Search Result is buggy for the settings app. When I try opening "Mouse and Touchpad" or "Display", nothing happens.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Type in "Mouse and Touchpad" in GNOME's Search bar
2. Try opening that particular option
3. Nothing happens

### Expected behavior
The Settings app should have launched to the specific page

### Screenshots
Do notice the mouse load:

[Screencast from 2023-10-17 23-10-29.webm](https://github.com/NixOS/nixpkgs/assets/113123021/5cbdf69d-fa50-4ce1-9c43-725df15fcfba)

### Additional context
\-

### Notify maintainers
@davidak
@bobby285271
@jtojnar
@Artturin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.11 (Tapir), 23.11pre534806.5e4c2ada4fcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(ashvith): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261679
