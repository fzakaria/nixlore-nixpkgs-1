From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AnyDesk: cannot open display: :1
Date: Tue, 07 Jan 2025 14:07:12 +0000
Message-ID: <371813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371813
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
With the latest version of anydesk (6.4.0), it fails to launch with the following error:
```
(.anydesk-wrapped:191322): Gtk-WARNING **: 15:06:48.160: cannot open display: :1

(anydesk:191314): Gtk-WARNING **: 15:06:48.180: cannot open display: :1
```
## Steps To Reproduce

Steps to reproduce the behavior:
1. Launch anydesk

## Expected behavior

The app should be launched without any issue
## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source`
## Notify maintainers

@shyim
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371813
