From: "ZhiZe-ZG" <ZhiZe-ZG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: not support input method
Date: Wed, 05 Feb 2025 02:13:42 +0000
Message-ID: <379470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379470
X-GitHub-Login: ZhiZe-ZG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

This appimage of joplin-desktop not support input method (ibus with rime or fcitx with rime). This makes it unusable for many non-ascii user.

I'm sure this is not a bug of joplin, cause the AUR version works <https://aur.archlinux.org/packages/joplin-appimage>.

### Steps to reproduce

NixOS

1. Enable input method ibus and install rime (package name `ibus-engines.rime`) on nixos.
2. Install `joplin-desktop`.
3. Input something by rime or other ibus input method. (This can not work.)

Nix (nix-env on Arch Linux)

1. Install input method (fcitx with rime).
2. Install `joplin-desktop` by nix-env.
3. Input something by rime or other fcitx input method. (This can not work.)

### Expected behaviour

Can input in joplin with ibus and fcitx input methods.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/dbgbmvhhg2sahm4hxprdrjn45jm0iw8p-nix-info
copying path '/nix/store/dbgbmvhhg2sahm4hxprdrjn45jm0iw8p-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/home/zhize/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379470
