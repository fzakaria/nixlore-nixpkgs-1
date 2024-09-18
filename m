From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow building vulkan-validation-layers on aarch64-darwin
Date: Wed, 18 Sep 2024 20:21:34 +0000
Message-ID: <342876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342876
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `vulkan-validation-layers` on aarch64-darwin fails. If I enable allowUnsupportedSystem it works fine but then vulkan won't detect the validation layers at runtime in a devShell.

### Steps to reproduce

Build `vulkan-validation-layers` on aarch64-darwin 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/theo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/93ni93d5g2v62kz9a0v3cwn5p0qrq8nl-lix-2.91.0/share`
 - nixpkgs: `/nix/store/6p3p9axsr8grjq74wm9rp6y5vh0kscqy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342876
