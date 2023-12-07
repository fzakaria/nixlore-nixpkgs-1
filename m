From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Thu, 07 Dec 2023 12:45:39 +0000
Message-ID: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`fcitx5` unable to work in `tor-browser` in `xfce`

Fcitx5 is an [nput method framework with a lightweight core, offering additional language support via addons, like Japanese, Korean and Chinese. Without it, we cannot type Japanese, Korean, and Chinese.

However, `fcitx5` is working fine with other browser like `firefox`
Is the nixpkgs version or `tor-borwser` implemented some kind of sandbox so that fcitx5 is not working with it?

### Expected behavior
Japanese, Korean or Chinese can be typed with `fcitx5` in `tor-browser`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61-hardened1, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272670
