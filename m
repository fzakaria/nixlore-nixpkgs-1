From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lightburn`: incompatible Qt library
Date: Sat, 11 Jan 2025 23:35:32 +0000
Message-ID: <373062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373062
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```nix
Cannot mix incompatible Qt library (5.15.15) with this library (5.15.17)
zsh: abort (core dumped)  lightburn
```
The Qt library for lightburn needs to be pinned to `5.15.15`

## Steps to reproduce

Steps to reproduce the behavior:

1. `export QT_PLUGIN_PATH=""; export QML_IMPORT_PATH=""; export NIXPKGS_ALLOW_UNFREE=1; export QT_QPA_PLATFORM=""; nix run nixpkgs#lightburn --impure`
2. incompatible Qt library error is produced

## Expected behavior

Lightburn should run as expected

## Additional context

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/lightburn/default.nix

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`

## Notify maintainers

@q3k

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373062
