From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heroic: Installation settings popup is not scrollable
Date: Sun, 27 Apr 2025 13:24:13 +0000
Message-ID: <402282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402282
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When installing a game with a large number of DLCs (see Dying Light on GoG as en example) the installation options popup is too big for the window.

Since the popup is not scrollable the game can't be installed (without shortcuts).

***The popup is scrollable when using the upstream AppImage.***

### Steps to reproduce

1. Install Heroic
2. Login to some store
3. Try to install a game with a lot of DLCs

### Expected behaviour

The popup being scrollable as it is in the upstream version.

### Screenshots

Nixpkgs
![Image](https://github.com/user-attachments/assets/4931112a-e02b-47af-b391-52ccd2178bc2)

Upstream AppImage
![Image](https://github.com/user-attachments/assets/7efb6533-8471-44db-a32b-1e1898282e8f)

### Relevant log output

[heroic-stderr.log](https://github.com/user-attachments/files/19929925/heroic-stderr.log)

`stdout` has Heroic's log which looks completely normal without any issues at all.

### Additional context

Transfered from https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/issues/4492.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers

@aidalgol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402282
