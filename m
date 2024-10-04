From: "qussaif10" <qussaif10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth not working on latest nixos-unstable commit
Date: Fri, 04 Oct 2024 14:56:10 +0000
Message-ID: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443
X-GitHub-Login: qussaif10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bluetooth does not work, i tried to connect my bluetooth headphones and it failed
### Steps To Reproduce
Steps to reproduce the behavior:
1. use latest nixos-unstable commit 27e30d177e57d912d614c88c622dcfdb2e6e6515
2. attempt to connect bluetooth device
3. ...

### Additional context
I can reproduce the issue on my machine

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241001.27e30d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lryfc8mhk1czqsa421di2y5nzz5c3b8m-source````
```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346443
