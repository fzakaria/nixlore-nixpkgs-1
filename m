From: "iskyd" <iskyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbitcoin-explorer - The command requires an ICU build.
Date: Sat, 11 May 2024 14:00:00 +0000
Message-ID: <310855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310855
X-GitHub-Login: iskyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
bx ec-to-ek throw error The command requires an ICU build.
Following this issue https://github.com/libbitcoin/libbitcoin-explorer/issues/321 it seems necessary to build bx using --with-icu

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-shell -p libbitcoin-explorer
bx ec-to-ek password b39586851d52222a098455b1283de23b3b984da16a492d96a4f62189677b8495
```

### Expected behavior
The command should run without any errors

### Notify maintainers
@asymmetric 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-28-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310855
