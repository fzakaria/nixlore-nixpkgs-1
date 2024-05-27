From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: whitebox-tools
Date: Mon, 27 May 2024 22:20:04 +0000
Message-ID: <315201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315201
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Do ``nix-shell -p whitebox-tools``
2. Running 23.11 here

### Build log

https://gist.github.com/timlinux/24b1a3a95b364fe2d9694b7367878ea2

### Additional context

None

### Notify maintainers

@figsoda 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

```
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rgykrcf1317564z15avkzv76g7c385m9-nix-info
copying path '/nix/store/rgykrcf1317564z15avkzv76g7c385m9-nix-info' from 'https://cache.nixos.org'...
Kartoza NixOS
_________________________________________________________
Command : Description
_________________________________________________________
🚀 nix run   : Open the management utilities menu
🆚 ./vscode  : Open VSCode ready to work on this flake
_________________________________________________________
Tim Sutton, 2024   https://github.com/timlinux/nix-config
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240504.651b470`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315201
