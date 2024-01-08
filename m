From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Klipper flash script is broken
Date: Mon, 08 Jan 2024 08:16:07 +0000
Message-ID: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build klipper-flash with conf for some AVR printer
2. Launch it (klipper-flash-?)
3. 

```
sh: line 1: /nix/store/6qc8zvk3y12dcisg9f7f9yr1i221cjzz-klipper-firmware-printer-unstable-2023-11-16/board-link: Read-only file system
Makefile:103: /nix/store/6qc8zvk3y12dcisg9f7f9yr1i221cjzz-klipper-firmware-printer-unstable-2023-11-16/board-link: No such file or directory
make: *** [Makefile:101: /nix/store/6qc8zvk3y12dcisg9f7f9yr1i221cjzz-klipper-firmware-printer-unstable-2023-11-16/board-link] Error 1
make: Leaving directory '/nix/store/8wzv1hfgxxpc9lnw2k3dry9mnknmwfga-source'
```

### Expected behavior
avrdude launching and flashing fw

### Additional context
It appears to be broken across all boards, not just AVR

### Notify maintainers

@cab404 :)

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279552
