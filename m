From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: docbook2X (cross-compilation)
Date: Wed, 25 Jun 2025 15:14:39 +0000
Message-ID: <419917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419917
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
git checkout nixpkgs-unstable
nix-build -A docbook2x --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }'
```

### Additional context

 The upstream [docbook2X-0.8.8.tar.gz](https://sourceforge.net/projects/docbook2x/files/docbook2x/0.8.8/docbook2X-0.8.8.tar.gz/download) `INSTALL` file states this:

> The docbook2X package supports VPATH builds (building in a location other than the source directory), but any newly generated documentation will not end up in the right place for installation and redistribution.
> Cross compilation is not supported at all.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.05 (Warbler), 25.05.803579.70c74b02eac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/gdz4yp5sjq3b1q0g9ad9hicqsx1alvif-nixos-25.05/nixos`

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419917
