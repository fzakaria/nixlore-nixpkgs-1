From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: phpPackages.psysh
Date: Wed, 28 Aug 2024 15:17:41 +0000
Message-ID: <337952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337952
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#phpPackages.psysh`

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/qbcxs22v1zhdz2j9bla4yac0qmg92anp-composer.lock.drv':
         specified: sha256-ur6mzla3uXeFL6aEHAPdpxGdvcgzOgTLW/CKPbNqeCg=
            got:    sha256-PQDWShzvTY8yF+OUPVJAV0HMx0/KnA03TDhZUM7ppXw=
error: 1 dependencies of derivation '/nix/store/gdhc1ya9ijnyxbc062mn8h5azdixs2ch-psysh-0.12.4.drv' failed to build
```
### Additional context

### Notify maintainers

@aanderse @drupol @Ma27 @piotrkwiecinski @talyz

(these are the explicit maintainers from `nix eval nixpkgs/master\#phpPackages.psysh.meta.maintainers --apply 'builtins.map ({github, ... }: github)'` because I do not know how to ping the php team. Sorry.)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.11 (Vicuna), 24.11.20240814.c3aa7b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/sfycwi72zfjsspidinx56ajaiffpyh17-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337952
