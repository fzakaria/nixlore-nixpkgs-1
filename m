From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xsnow broken
Date: Sun, 01 Dec 2024 12:53:42 +0000
Message-ID: <360757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360757
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```
(xsnow:265684): GLib-GIO-ERROR **: 13:51:13.161: No GSettings schemas are installed on the system
Trace/breakpoint trap
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix shell nixpkgs#xsnow --command xsnow`

## Expected behavior

N/A

## Screenshots

N/A

## Additional context
N/A

## Metadata

fetching path input 'path:/nix/store/4wjygyks9w9z3548738hpfjnaqvwxmcw-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05.20241128.fa42b5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/w4r255xy5az98q5im6m7yzx5536qa8dy-plasma-workspace-6.2.4/etc/xdg/nix/nix.conf:/nix/store/b06v1z7pgfdcv6iix1mja9ych2yp6zw3-kglobalacceld-6.2.4/etc/xdg/nix/nix.conf:/nix/store/pdgsrs8i0crldkl8n2cp9jx3h06rcnzc-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/w4r255xy5az98q5im6m7yzx5536qa8dy-plasma-workspace-6.2.4/etc/xdg/nix/nix.conf:/nix/store/b06v1z7pgfdcv6iix1mja9ych2yp6zw3-kglobalacceld-6.2.4/etc/xdg/nix/nix.conf:/nix/store/pdgsrs8i0crldkl8n2cp9jx3h06rcnzc-baloo-6.8.0/etc/xdg/nix/nix.conf:/nix/store/w4r255xy5az98q5im6m7yzx5536qa8dy-plasma-workspace-6.2.4/etc/xdg/nix/nix.conf:/nix/store/b06v1z7pgfdcv6iix1mja9ych2yp6zw3-kglobalacceld-6.2.4/etc/xdg/nix/nix.conf:/nix/store/pdgsrs8i0crldkl8n2cp9jx3h06rcnzc-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i1ygn3qj0pbvvkkknm1csk9hkjsxf46w-lix-2.91.1/share`
 - nixpkgs: `/nix/store/4wjygyks9w9z3548738hpfjnaqvwxmcw-source`

## Notify maintainers

@robberer

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360757
