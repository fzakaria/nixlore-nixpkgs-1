From: "KSPAtlas" <KSPAtlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: android-studio-full
Date: Fri, 29 Nov 2024 22:21:52 +0000
Message-ID: <360247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360247
X-GitHub-Login: KSPAtlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Attempt to install the android-studio-full package, after enabling unfree packages and agreeing to the Android SDK license.

## Build log

No build log seems to have been created, i tried `nix log` but it just reported no build log made.

Build Log
```
```
## Additional context

The build would get stuck on downloading a particular armv8 zip file, experiencing timeouts and essentially freezing

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@alapshin @JohnRTitor @numinit

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360247
