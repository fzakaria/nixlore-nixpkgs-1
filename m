From: "skynet-gh" <skynet-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox crashes with Scudo error "corrupted chunk header" using hardened.nix profile on 24.11
Date: Sun, 01 Dec 2024 00:25:30 +0000
Message-ID: <360616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360616
X-GitHub-Login: skynet-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`firefox` no longer starts on NixOS 24.11 when using the [hardened profile](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix).

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use `<nixpkgs/nixos/modules/profiles/hardened.nix>` in `imports`
2. Run `firefox` in a terminal and get:
```
Scudo ERROR: corrupted chunk header at address 0x6a25782cfda0
```
## Expected behavior

`firefox` runs on 24.11 even when using the `hardened.nix` profile.

## Screenshots

n/a

## Additional context

Using GNOME, Wayland

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62-hardened1, NixOS, 24.11 (Vicuna), 24.11.709933.c71ad5c34d51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@joachifm @emilazy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360616
