From: "Treeways" <Treeways@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sayonara: Segfaults on library scan/thumbnail load
Date: Sun, 01 Jun 2025 14:31:46 +0000
Message-ID: <412958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412958
X-GitHub-Login: Treeways
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Upon scanning my library, the Nixpkgs version of Sayonara segfaults.

The Flatpak version works fine - so I ran a scan and copied the data over with:

`cp ~/.var/app/com.sayonara_player.Sayonara/config/sayonara/* ~/.config/sayonara/`

Initially, it seemed to load fine. However, upon scrolling down a little bit in my library, Sayonara tried to load library thumbnails, then segfaulted once more.

I have tested smaller parts of my music library and they scanned/loaded without problems, so I'm guessing it's due to a specific music file in my library - however, the Flatpak version works fine, so I'm not sure what's going on.

### Steps to reproduce

Either:
- Scan a big music library.
- Import config data from a working scan on Flatpak's Sayonara, then scroll down a bit and load music thumbnails.

### Expected behaviour

Sayonara should not segfault and crash.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/d0gkkdlqbd27j94malk85bqi1qircfia-nixos-25.05/nixos`

### Notify maintainers

@deepfire

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412958
