From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imagemagic "label" option doesn't produce text
Date: Wed, 28 Aug 2024 01:35:46 +0000
Message-ID: <337834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337834
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `label` with the magick command does not produce any text in the output image. I have tested this on a Gentoo machine that has version 7.1.1-25 and it works there. Does not work in 24.05 or unstable versions of imagemagick.

### Steps To Reproduce
Steps to reproduce the behavior:
1. magick label:"Test" output.png
2. View output.png in any image viewer.

### Expected behavior
output.png should be a white image with black text that says "Test".

### Screenshots
![2024-08-27_20-31](https://github.com/user-attachments/assets/25959a35-93ab-446c-9170-3de7bcac2383)

### Additional context
Searching through other bug reports I saw something that made me think that perhaps imagemagick wasn't packaged properly to allow this to work, something like  #82749

### Notify maintainers

@erictapen @dotlambda @rhendric

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.05 (Uakari), 24.05.20240824.2527da1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/h95427cj0sswxq6k6v9qhhwnimgnhwhp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337834
