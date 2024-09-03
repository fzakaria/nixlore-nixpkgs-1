From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starting an additional Xorg server freezes the system
Date: Tue, 03 Sep 2024 21:07:06 +0000
Message-ID: <339351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339351
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I start an additional Xorg server on tty8, the whole interaction with the system freezes. I am able to login to ssh and kill the Xorg server, though.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Having an Xorg server on tty7, try to start an Xorg server on tty8: startx -- :2 vt8

### Expected behavior
An Xorg server that works on tty8, just like it does on Debian. I downloaded Debian 12 and installed it and confirmed that this works perfectly there.

### Additional context
I have tried to generate an Xorg file and start it as such:

sudo startx -- :2 vt8 -config /root/xorg.conf.new

With this, the same thing happens.

### Notify maintainers

### Metadata
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.4, channels(root): "home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware", channels(b0ef): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339351
