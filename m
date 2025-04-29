From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nerd-fonts: M+ font package containing invalid character
Date: Tue, 29 Apr 2025 22:12:41 +0000
Message-ID: <402922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402922
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

M+ fonts package was used to name `nerd-fonts.mplus`, but then it was changed to `nerd-fonts.m+`. Now referring the package name in either nix configuration or nix-shell will cause syntax error.

### Steps to reproduce

1. Add `nerd-fonts.m+` package in `configuration.nix`
2. Run `sudo nixos-rebuild switch`
3. See a syntax error

### Expected behaviour

Nix should be rebuilt succesfully with the package

### Screenshots

_No response_

### Relevant log output

```console
error: syntax error, unexpected '+'
       at /etc/nixos/configuration.nix:53:19:
           52|       nerd-fonts.iosevka
           53|       nerd-fonts.m+
             |                   ^
           54|       noto-fonts
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05pre787278.c11863f1e964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/bi9jka5ns62rxkh5dhr416qgk6dh4ca4-nixos/nixos`

### Notify maintainers

@doronbehar @rc-zb 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402922
