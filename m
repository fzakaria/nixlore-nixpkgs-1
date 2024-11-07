From: "PhilVoel" <PhilVoel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pyload-ng
Date: Thu, 07 Nov 2024 00:57:48 +0000
Message-ID: <354115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354115
X-GitHub-Login: PhilVoel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pyload-ng`

### Build log

Output of `nix log /nix/store/g8z4i906cpfm9slhibk16fw273m67zgz-pyload-ng-0.5.0b3.dev85.drv`: https://gist.github.com/PhilVoel/11dc82f73a2b171b49b5f0af2ad5bc22

### Additional context

I use it through `config.services.pyload` which does use the lastest version.
When i last updated my flake inputs (Oct 16) the build worked (`bs39xjl00q2ncxi3pzhk1jbak4phrr3n-pyload-ng-0.5.0b3.dev85` in the store). Now it still seems to build the package successfully but complains at the very end that the runtime dependency `js2py` is not installed.

### Notify maintainers

@ruby0b

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241014.c0b1da3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wdk3xa0vwx7swjdl1samf1bccvyyzfc1-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354115
