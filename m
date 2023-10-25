From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glamoroustoolkit: No GSettings schemas are installed on the system
Date: Wed, 25 Oct 2023 13:20:43 +0000
Message-ID: <263339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263339
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
[suhr@nixos:~]$ GlamorousToolkit
Gtk-Message: 16:16:22.784: Failed to load module "colorreload-gtk-module"

(GlamorousToolkit:9426): GLib-GIO-ERROR **: 16:16:22.836: No GSettings schemas are installed on the system
Trace/breakpoint trap (образ памяти сброшен на диск)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install glamoroustoolkit and run it

### Expected behavior
GlamorousToolkit should not crash.

### Additional context

https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats#GLib-GIO-Message:_Using_the_.27memory.27_GSettings_backend._Your_settings_will_not_be_saved_or_shared_with

### Notify maintainers

@akgrant43

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263339
