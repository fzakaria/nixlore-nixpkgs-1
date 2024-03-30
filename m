From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 32 bit elf not stripped
Date: Sat, 30 Mar 2024 06:48:21 +0000
Message-ID: <300182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300182
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when cross compiling to 32 bit linux, the produced outputs will not be stripped

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#pkgsCross.gnu32.hello`
2. check outputted file for debug symbols
3. debug symbols will be present

### Expected behavior
no debug symbols, like 64 bit builds

### Additional context
this can cause the binary to be ~20% bigger

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300182
