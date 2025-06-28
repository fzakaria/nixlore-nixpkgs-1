From: "ssoouurrggrraappeess" <ssoouurrggrraappeess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geist-font: In italics when used as UI font
Date: Sat, 28 Jun 2025 17:50:34 +0000
Message-ID: <420802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420802
X-GitHub-Login: ssoouurrggrraappeess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When setting Geist (i.e. Geist Regular) as UI fonts (in GNOME, at least), it appears as Italics. This does not occur with other fonts, and does not occur when using geist-font from nixpkgs-25.05

### Steps to reproduce

Use nixpkgs-unstable
Add geist-font to package list
Set "Geist Regular" as GNOME UI font using the following lines in home.nix:
```
# home.nix
gtk = {
  enable = true;
  font.name = "Geist Regular"
};

fonts.fontconfig = {
  defaultFonts = {
    sansSerif = [ "Geist Regular" ];
  };
};
```

### Expected behaviour

Geist is used as UI font, and does not appear italicized.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers

@x0ba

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420802
