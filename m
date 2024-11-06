From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Command `librewolf` launch tor-browser instead when another `tor-browser --allow-remote` instance exist
Date: Wed, 06 Nov 2024 15:10:51 +0000
Message-ID: <354033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354033
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Starting from tor-browser 14.0, if an instance `tor-browser --allow-remote` is already launched, type `librewolf` command will launch tor-browser instead of librewolf.
Both `librewolf` and `tor-browser` are installed from `nixos-unstable` branch to keep up with updates.

It does not affect `librewolf-unwrapped` though, but I cannot launch librewolf in application launcher with it.

Tested tor-browser version: 14.0 and 14.0.1
Tested librewolf version: 131.0.3

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install both `librewolf` and `tor-browser` package from `nixos-unstable` branch
2. Type command `tor-browser --allow-remote` to launch tor-browser
3. Type command `librewolf`
4. Above step launch tor-browser instead

### Expected behavior
command `librewolf` should launch librewolf no matter what condition.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53-hardened1, NixOS, 24.05 (Uakari), 24.05.20241104.d063c1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354033
