From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: Failed to find executable TERMINFO
Date: Sun, 29 Jun 2025 02:42:48 +0000
Message-ID: <420903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420903
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/kovidgoyal/kitty/issues/8763#issuecomment-3016240127

Basically when running kitty with a sudo shim, it will error and say:

```
❯ sudo
Failed to find executable TERMINFO=/nix/store/18834s94kgmrm2xn1f3pi75b4frx8sq1-kitty-0.42.1/lib/kitty/terminfo: No such file or directory
```

when it should work like this (in foot):

```
❯ sudo
Usage: run0-sudo-shim

Options:
  -h, --help  Print help
```

### Steps to reproduce

1. Install kitty
2. Use fish
3. try to run sudo with a sudo shim

### Expected behaviour

Kitty would run the executable properly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250628.340deb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250628-33122e7
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/codebam/.config/nix/nix.conf:/nix/store/xmwnlbinlcjjzm3p46yamsxzifwvq9n8-stylix-kde-config/nix/nix.conf:/home/codebam/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/codebam/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/codebam/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/87l7w9xyldr6g3ij63w9pd7b0gpm9h6l-lix-2.94.0-dev-pre20250628-33122e7/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n01jxyxhlbg3bm6rz3pfbdpig3hz3vwr-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420903
