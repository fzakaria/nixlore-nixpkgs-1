From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glfw: EGL library not found
Date: Thu, 21 Nov 2024 01:20:40 +0000
Message-ID: <357732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357732
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

GLFW tries to load libEGL but can't.
```
WARNING: GLFW: Error: 65542 Description: EGL: Library not found
WARNING: GLFW: Failed to initialize Window
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run a GLFW application, for example I'm trying to use Raylib

## Expected behavior

GLFW manages to load libEGL, and the application starts properly.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 25.05 (Warbler), 25.05.20241117.2b45d4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-devpre20241109_d0e0969
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/diniamo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/diniamo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/diniamo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/diniamo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yrgvc5r60s08ykwrfls47jk1xmqqqrvb-lix-patched-2.92.0-devpre20241109_d0e0969/share`
 - nixpkgs: `/nix/store/r5kb5jhbzr07ybvkfqx42z63lqnxbq57-source`
```

Do note though, that this issue isn't present on my system nixpkgs.

## Notify maintainers

@MarcWeber @Scrumplex @Twey 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357732
