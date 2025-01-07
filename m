From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE partition manager refuses to touch bcachefs and exfat partitions
Date: Tue, 07 Jan 2025 22:11:33 +0000
Message-ID: <371936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371936
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. `programs.partition-manager.enable = true`
2. Launch KDE Partition Manager from the Plasma launcher

## Screenshots

![image](https://github.com/user-attachments/assets/1a408ad8-0ca1-4177-8b31-fbeed983e411)

## Additional context

I do have those tools available in shells (via systemPackages) but seems they need to be added to the partition-manager wrapper.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xxx/.config/nix/nix.conf:/nix/store/ll9q66wms368m0vip68ylvqz25alwpmh-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8d7aprhgyvmkkni0zwafndp5j0cvv12v-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/381q8zbn83gz3mqapz2j5s7gayivf7yk-baloo-6.9.0/etc/xdg/nix/nix.conf:/home/xxx/.config/kdedefaults/nix/nix.conf:/nix/store/ll9q66wms368m0vip68ylvqz25alwpmh-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8d7aprhgyvmkkni0zwafndp5j0cvv12v-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/381q8zbn83gz3mqapz2j5s7gayivf7yk-baloo-6.9.0/etc/xdg/nix/nix.conf:/nix/store/ll9q66wms368m0vip68ylvqz25alwpmh-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/8d7aprhgyvmkkni0zwafndp5j0cvv12v-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/381q8zbn83gz3mqapz2j5s7gayivf7yk-baloo-6.9.0/etc/xdg/nix/nix.conf:/home/xxx/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xxx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xxx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6dxshp2qaas92v7d36baf7y95q0v98dn-lix-2.91.1/share`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`

## Notify maintainers

@K900

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371936
