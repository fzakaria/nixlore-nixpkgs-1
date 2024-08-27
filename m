From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: nixpkgs Install the specified version
Date: Tue, 27 Aug 2024 02:48:40 +0000
Message-ID: <337617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337617
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

![图片](https://github.com/user-attachments/assets/bde0cf5f-be7d-416d-b161-a132b91c33df)
过去我遇到了两个错误 64gram和wezterm 更新失败 当时不得不移除了他们 不知道怎么固定版本 网上的教程还是一头雾水
使用https://github.com/XNM1/linux-nixos-hyprland-config-dotfiles 为基础

In the past I've had two errors, 64gram and wezterm update failure, and had to remove them at the time. I don't know how to fix the version, and the online tutorials are still confusing.
Use https://github.com/XNM1/linux-nixos-hyprland-config-dotfiles as a base.

https://www.nixhub.io/packages/linuxKernel.packages.linux_lqx.zfs
![图片](https://github.com/user-attachments/assets/aaf6b0f6-845d-4df9-af54-57681178b51e)
想使用2.2.5-6.9.11 这是zfs最新支持的内核 相关配置在https://github.com/XNM1/linux-nixos-hyprland-config-dotfiles/blob/main/nixos/linux-kernel.nix
Would like to use 2.2.5-6.9.11 This is the latest supported kernel for zfs The relevant configuration is at https://github.com/XNM1/linux-nixos-hyprland-config-dotfiles/blob/main/nixos/linux-kernel.nix
希望有针对linuxKernel.packages.linux_lqx指定版本 和 64gram这类普通软件包的示例
I'd like to see examples for linuxKernel.packages.linux_lqx for specific versions and 64gram for common packages.
## Proposal

## Checklist

- [ ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337617
