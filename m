From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: /usr/bin/xdg-open: No such file or directory
Date: Wed, 09 Jul 2025 19:21:52 +0000
Message-ID: <423871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423871
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to open any "Browse local files" items causes this error to be printed to the logs:
```
/usr/bin/xdg-open: No such file or directory
```
and no window opens

I assume xdg-open is missing from the FHS environment?

### Steps to reproduce

- Right click any game from the Steam library -> Manage -> Browse local files

### Expected behaviour

System file browser is supposed to open to the game directory

### Screenshots

_No response_

### Relevant log output

```console
sh: line 1: /usr/bin/xdg-open: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250704.5c724ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/0chfiwr49jqvg96sary5hj4zk025vsl0-plasma-workspace-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/y0x9wnjf2cqfkjd24ddmnk294nxxv4df-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/0chfiwr49jqvg96sary5hj4zk025vsl0-plasma-workspace-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/y0x9wnjf2cqfkjd24ddmnk294nxxv4df-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/46y07b55mx7klhqw9sryjyz7jmc33z3i-lix-2.93.2/share`
 - nixpkgs: `/nix/store/cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001 @Atemu @K900 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423871
