From: "Radeox" <Radeox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak broken after last update (OSTree/Curl error)
Date: Tue, 05 Nov 2024 17:42:51 +0000
Message-ID: <353878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353878
X-GitHub-Login: Radeox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm on nixos-unstable of two of my pc's with similar hardware and the share pretty much the configuration but on one of them I get this error since this morning:
```bash
$ flatpak update
Looking for updates…

Nothing to do.
**
OSTree:ERROR:src/libostree/ostree-fetcher-curl.c:534:sock_cb: code should not be reached
Bail out! OSTree:ERROR:src/libostree/ostree-fetcher-curl.c:534:sock_cb: code should not be reached
Aborted (core dump creato)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable flatpak service
2. Try any flatpak command (update/install/ecc...)

### Expected behavior
Flatpak should work normally like on the other pc

### Extra
My configuration if it could provide more context.

https://github.com/Radeox/dotfiles/tree/main/nixos

I'm using [nix-flatpak](https://github.com/gmodena/nix-flatpak) but I've already tested the configuration without the module without any luck.

### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353878
