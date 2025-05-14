From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: q2pro: fails to create SDL window
Date: Wed, 14 May 2025 15:21:37 +0000
Message-ID: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to open the app on aarch64-darwin you get:
```
------- FS_Init -------
Current search path:
/Users/carlossless/.q2pro/baseq2/pak3.pkz (118 files)
/Users/carlossless/.q2pro/baseq2/pak2.pak (2 files)
/Users/carlossless/.q2pro/baseq2/pak1.pak (279 files)
/Users/carlossless/.q2pro/baseq2/pak0.pak (1106 files)
/Users/carlossless/.q2pro/baseq2
/nix/store/b3kjd6qpbhppjc7v88izmh2ik8a5n0ly-q2pro-0-unstable-2025-05-03/share/q2pro/baseq2
1387 files in PAK files
118 files in PKZ files
-----------------------
Execing default.cfg
Execing links.cfg
Execing config.cfg
------- R_Init -------
Using video driver: sdl
Couldn't create SDL window: Invalid window
Falling back to failsafe config
Couldn't create SDL window: Invalid window
********************
FATAL: Couldn't initialize refresh: Couldn't create SDL window: Invalid window
********************
```

### Steps to reproduce

1. Build and launch current version of q2pro in nixpkgs master on aarch64-darwin.

### Expected behaviour

q2pro successfully creates a window and works further as it should

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.14`
 - channels(carlossless): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407056
