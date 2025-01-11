From: "rafalb8" <rafalb8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MangoHud not loading with MANGOHUD=1 environment variable
Date: Sat, 11 Jan 2025 10:58:22 +0000
Message-ID: <372906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372906
X-GitHub-Login: rafalb8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Starting programs with `MANGOHUD=1` env variable doesn't load Mangohud.

## Steps To Reproduce
Run this command:
```sh
MANGOHUD=1 vkgears
```
## Expected behavior

MangoHud loaded and displayed on screen.

## Additional context

Can be fixed temporarily by using `LD_PRELOAD` env variable.
```sh
LD_PRELOAD="/nix/store/gxcgm91cipxp5a3sxn0inqq3ylfb0dsc-mangohud-0.7.2/lib/mangohud/libMangoHud.so" MANGOHUD=1 vkgears
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`
 ```
## Notify maintainers

@kira-bruneau @zeratax

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372906
