From: "imsuck" <imsuck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi: IMEs (fcitx5, ibus) not working in rofi
Date: Tue, 04 Mar 2025 14:50:18 +0000
Message-ID: <387025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387025
X-GitHub-Login: imsuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`rofi` disregards IMEs like fcitx5, ibus, and their keybinds even though they should be supported.

### Steps to reproduce

1. Have `fcitx5` installed and running (with some plugins like `fcitx5-mocz`).
2. Run: `nix shell nixpkgs#rofi`.
3. Execute: `rofi -show drun`.
4. Type some words or try to change input methods via keybindings.

### Expected behaviour

IME should work like in other programs' text field.

### Screenshots

N/A

### Relevant log output

```console
N/A
```

### Additional context

Arch's `rofi` package works as expected (is this appropriate?)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17-1-lts, EndeavourOS, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/9wy197j8p04lv8l9nzvaixr573sibgpi-nixpkgs/nixpkgs`

### Notify maintainers

@bew 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387025
