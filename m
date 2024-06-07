From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-boxes: can't create a VM with UEFI firmware
Date: Fri, 07 Jun 2024 19:50:27 +0000
Message-ID: <318079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318079
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to create a simple Ubuntu 24.04 VM from official ISO image with UEFI firmware, I get this error:

![Screenshot from 2024-06-07 21-44-06](https://github.com/NixOS/nixpkgs/assets/9713907/16f3879b-bb72-4ed4-a081-91f1d219e2fa)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gnome.gnome-boxes package
2. Run gnome-boxes
3. Try to create a VM with UEFI firmware

### Expected behavior

VM is created and boots just fine.

### Screenshots

Shown above.

### Notify maintainers

@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318079
