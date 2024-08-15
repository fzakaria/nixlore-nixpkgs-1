From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.aalib
Date: Thu, 15 Aug 2024 21:26:57 +0000
Message-ID: <334962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334962
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pkgsLLVM.aalib*

### Build log

![image](https://github.com/user-attachments/assets/9fce4cff-915c-46d3-95d4-9323c4bd2569)

### Additional context

It seems like https://github.com/NixOS/nixpkgs/blob/cbccff9966414c2078f8f2af2d2e837fa2562036/pkgs/development/libraries/aalib/clang.patch needs an additional patch to aalib.c...

### Notify maintainers

@reckenrode 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/334962
