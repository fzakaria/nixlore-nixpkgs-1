From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-desktop-portal-1.18.4 after 354b423fc
Date: Tue, 31 Dec 2024 23:00:35 +0000
Message-ID: <369807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369807
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build nixpkgs/master

## Build log
```
error: builder for '/nix/store/x1m2cmi9phlz9kgyh9bz5hkkdswrvppn-xdg-desktop-portal-1.18.4.drv' failed with exit code 1;
       last 25 log lines:
       > 17/28 xdg-desktop-portal:portals / test-portals-trash                 OK              1.04s   2 subtests passed
       > 18/28 xdg-desktop-portal:portals / test-portals-wallpaper             OK              1.91s   6 subtests passed
       > 19/28 xdg-desktop-portal:portals / limited-portals-openfile           OK              2.61s   15 subtests passed
       > 20/28 xdg-desktop-portal:portals / limited-portals-savefile           OK              1.77s   7 subtests passed
       > 21/28 xdg-desktop-portal / test-permission-store                      OK              0.05s   14 subtests passed
       > 22/28 xdg-desktop-portal / test-xdp-utils                             OK              0.01s   6 subtests passed
       > 23/28 xdg-desktop-portal:pytest / pytest test_trash                   OK              0.63s
       > 24/28 xdg-desktop-portal:pytest / pytest test_clipboard               OK              4.67s
       > 25/28 xdg-desktop-portal:pytest / pytest test_inputcapture            OK              6.73s
       > 26/28 xdg-desktop-portal:pytest / pytest test_email                   OK              6.85s
       > 27/28 xdg-desktop-portal:pytest / pytest test_remotedesktop           OK              8.45s
       > 28/28 xdg-desktop-portal:pytest / pytest test_globalshortcuts         OK             13.21s
       >
       > Summary of Failures:
       >
       > 10/28 xdg-desktop-portal:portals / test-portals-notification  ERROR           0.57s   killed by signal 6 SIGABRT
       >
       > Ok:                 26
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            1
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/x1m2cmi9phlz9kgyh9bz5hkkdswrvppn-xdg-desktop-portal-1.18.4.drv'.
```
## Additional context

## Metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05.20241231.845ffb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lg6pvih04m4sjh52avj22ql2scs23c8j-source`

## Notify maintainers

@jtojnar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369807
