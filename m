From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing `man` page of `GNU parallel`
Date: Mon, 11 Dec 2023 22:17:19 +0000
Message-ID: <273650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273650
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I am so new to NixOS, maybe I just miss something.
`man` page is of great importance for such a program like `GNU parallel`.
`parallel --help` is not enough.
Please let me know if there are some methods to install manpage in a way that is specific to NixOS.
Thank you so much!

### Describe the bug
```
$ man parallel
No manual entry for parallel
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ...install `parallel` in `/etc/nixos/configuration.nix`
2. ...run `man parallel`
3. ...return `No manual entry for parallel`

### Expected behavior
parallel manual shows up.

@pSub @vrthra @tomberek

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61-hardened1, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273650
