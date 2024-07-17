From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat-uos: cannot launch: Segmentation fault
Date: Wed, 17 Jul 2024 08:42:14 +0000
Message-ID: <327860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327860
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Segmentation fault prevents `wechat-uos` from launching.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install wechat-uos from master branch
2. Run command `wechat-uos`
```
[0717/011423.570562:ERROR:directory_reader_posix.cc(42)] opendir /home/ulysses/.xwechat/crashinfo/attachments/87ea53f2-53b6-4bcd-9fd8-2b455a4eb49d: No such file or directory (2)
/nix/store/b8j5hyg6pwa0ww3c48lamw2k3ayv6d87-wechat-uos-launcher: line 14:  6973 Segmentation fault      (core dumped) /nix/store/5jklq1cc6pskky719gh0f64sz9nlafwj-wechat-uos-1.0.0.241/opt/apps/com.tencent.wechat/files/wechat
```
### Expected behavior
WeChat launches.

### Screenshots

### Additional context
1d2d850e works, so it is NOT #309435 that broke the package.

### Notify maintainers

@pokon548

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.97, NixOS, 24.05 (Uakari), 24.05.2580.194846768975`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327860
