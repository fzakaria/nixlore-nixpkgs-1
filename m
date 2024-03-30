From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kstars
Date: Sat, 30 Mar 2024 13:01:22 +0000
Message-ID: <300227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300227
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

There is a hash mismatch for kstars in nixpkgs-unstable

Steps to reproduce the behavior:
1. `nix build nixpkgs#kstars`

### Build log

```
$ nix build nixpkgs#kstars
error: hash mismatch in fixed-output derivation '/nix/store/0ps64p08rn47dwp7bvn5fvnlcd6qya3h-source.drv':
         specified: sha256-28RRW+ncMiQcBb/lybEKTeV08ZkF3IqLkeTHNW5nhls=
            got:    sha256-enID8edG6JS0uOeHFnPjswHXSp2v444JKf/388/2DzI=
error: 1 dependencies of derivation '/nix/store/ds1ipaxn309705gwibzxcvrp4dgqr5w0-kstars-3.6.9.drv' failed to build
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@timput
@hjones2199

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300227
