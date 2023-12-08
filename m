From: "potjesoep" <potjesoep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ns-usbloader crashes when trying to open file picker
Date: Fri, 08 Dec 2023 00:17:07 +0000
Message-ID: <272798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272798
X-GitHub-Login: potjesoep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when i click on any button that would open a file picker the program crashes with these errors
```
(java:61243): GLib-GIO-ERROR **: 01:08:49.051: No GSettings schemas are installed on the system
fish: Job 1, 'sudo ns-usbloader' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. add `programs.ns-usbloader.enable = true` to your system configuration and rebuild
2. launch `ns-usbloader`
3. click on "select files"

### Expected behavior
a file picker should open

### Screenshots
N/A

### Additional context
I am using a the `plasmawayland` session

### Notify maintainers

@soupglasses

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3-zen1, NixOS, 24.05 (Uakari), 24.05.20231201.91050ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272798
