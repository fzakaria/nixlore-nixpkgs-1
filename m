From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice-desktopeditors: installed fonts not listed
Date: Mon, 13 Jan 2025 18:34:16 +0000
Message-ID: <373521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373521
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Installed font's (either system or user) do not appear as choices in the font drop down menu.

### Steps to reproduce

1. Have font and and `onlyoffice-desktopeditors` installed:
```
  users.users = {
    username = {
      isNormalUser = true;
      extraGroups = [ "corectrl" "networkmanager" "wheel" "libvirtd" ];
      packages = with pkgs; [
        libre-baskerville
        onlyoffice-desktopeditors
      ];
    };
  };
```
2. Try to change font from default to installed font

### Expected behaviour

See all fonts installed as available choices.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

Without an adjustment to my nix config, all my fonts are available in GIMP and WPS Office.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.712512.3f0a8ac25fb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@GTrunSec @nh2 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373521
