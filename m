From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KleverNotes: broken text rendering
Date: Fri, 27 Sep 2024 22:24:37 +0000
Message-ID: <344960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344960
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Text in the preview pane is messed up and barely readable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch KleverNotes
2. Open demo "note" document

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
![image](https://github.com/user-attachments/assets/8e14435e-a7ee-4165-97e4-2d2dd80c2d61)
![image](https://github.com/user-attachments/assets/b0d464c3-00dc-48e7-bdb5-74ce96617ad6)

### Additional context
Plasma Wayland on Nvidia driver 560.35.03

### Notify maintainers
@NixOS/qt-kde 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix shell nixpkgs#nix-info -c nix-info -m
- system: `"x86_64-linux"`
- host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aidan/.config/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/nix/store/98i0v86x0psgskmzpi7wzhn3nvprx67g-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/bdwk43632w4zkzmvhcvzzb3ahls6874z-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/fwfr2cz87g94h3h0cis7jbvv06d84hm9-baloo-6.5.0/etc/xdg/nix/nix.conf:/nix/store/98i0v86x0psgskmzpi7wzhn3nvprx67g-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/bdwk43632w4zkzmvhcvzzb3ahls6874z-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/fwfr2cz87g94h3h0cis7jbvv06d84hm9-baloo-6.5.0/etc/xdg/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aidan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aidan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aidan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/q2amg0h5sg2j4x0z6173wwz8nhk4q5xx-lix-2.91.0/share`
- nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344960
