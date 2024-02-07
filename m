From: "wrdls" <wrdls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pyp and python311Packages.pyp
Date: Wed, 07 Feb 2024 10:28:44 +0000
Message-ID: <286964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286964
X-GitHub-Login: wrdls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pyp` or `python311Packages.pyp`

### Build log

https://gist.github.com/wrdls/9aff343a075a71e76db6046e4b58e85d

### Additional context

Add any other context about the problem here.

### Notify maintainers

@AndersonTorres @rmcgibbo

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (1.03 MiB download, 8.17 MiB unpacked):
  /nix/store/sd5rjic7227bl5sjpj1477xj4xkgy4vi-DarwinTools-1
  /nix/store/5cvi09jkz66vlp62zbqxvjybc6yn1cqh-bash-interactive-5.2-p21
  /nix/store/k0kdyipv3krqpm122af691llklkzawm8-nix-info
copying path '/nix/store/sd5rjic7227bl5sjpj1477xj4xkgy4vi-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/5cvi09jkz66vlp62zbqxvjybc6yn1cqh-bash-interactive-5.2-p21' from 'https://cache.nixos.org'...
copying path '/nix/store/k0kdyipv3krqpm122af691llklkzawm8-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/6gjnggwf6024m5yj8gz04g8pv3ilfz98-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286964
