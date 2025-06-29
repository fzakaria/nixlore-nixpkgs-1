From: "artempavlov" <artempavlov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: marktext: desktop entry missing
Date: Sun, 29 Jun 2025 07:59:44 +0000
Message-ID: <420935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420935
X-GitHub-Login: artempavlov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The desktop entry for marktext is missing in my system (KDE Plasma 6). I believe it is due to .desktop file being copied to the wrong directory during installPhase [on this line](https://github.com/NixOS/nixpkgs/blob/a48741b083d4f36dd79abd9f760c84da6b4dc0e5/pkgs/by-name/ma/marktext/package.nix#L139) as it should be $out/share/application**s**/marktext.desktop instead of $out/share/application/marktext.desktop

### Steps to reproduce

1. Install marktext into a nixos system with KDE Plasma 6 from nixos-25.05

### Expected behaviour

Desktop entry should be present

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.20250625.7284e2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rf07lvgmjakj2mnwbd99n2bdd76sjvps-source`

### Notify maintainers

@nh2 
@eduarrrd 
@Bot-wxt1221 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420935
