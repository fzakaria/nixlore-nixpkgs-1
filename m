From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: super-slicer: segfault on startup
Date: Thu, 19 Dec 2024 23:15:48 +0000
Message-ID: <366667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366667
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`super-slicer` segfaults on startup. `super-slicer-latest` and `super-slicer-beta` both seem to be working correctly.

```
22:54:58: Debug: Adding duplicate image handler for 'JPEG file'
[2024-12-19 22:54:58.537073] [0x00007f4674be76c0] [error]   Unable to open connection to spacenavd
22:54:58: Debug: Unrecognized accel key 'Dèl', accel string ignored.
22:54:58: Debug: "Shift+Tab" is not supported as a keyboard accelerator with GTK
22:54:58: Debug: window wxTreeCtrl(0x55a24354d790) lost focus even though it didn't have it
22:54:58: Debug: window wxTreeCtrl(0x55a24354d790) lost focus even though it didn't have it
zsh: segmentation fault (core dumped)  ./result/bin/superslicer
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `super-slicer`
2. run it
3. watch it segfault

## Expected behavior

It starts and works.

## Screenshots

N/A

## Additional context

N/A

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`
```

## Notify maintainers

@cab404  @hesiod

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366667
