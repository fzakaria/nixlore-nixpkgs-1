From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gnome-online-accounts 3.48` is incompatible with `libxml2 2.12`
Date: Sun, 10 Mar 2024 12:05:54 +0000
Message-ID: <294711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294711
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gnome-online-accounts` crashes on startup if a Microsoft exchange account is configured. See https://gitlab.gnome.org/GNOME/libxml2/-/issues/702

### Steps To Reproduce

Register an EWS account in `gnome-control-center`.

### Expected behavior

`gnome-online-accounts` does not crash.

### Notify maintainers

`gnome-online-accounts` needs to be bumped to `3.49`.

@bobby285271
@hedning
@jtojnar
@dasj19
@amaxine

### Metadata
```console
$ nix run -- nixpkgs#nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240224.73de017`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(pjungkamp): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gzv0nsm8d5js3wzq2mr1sv9lfp1iyail-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294711
