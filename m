From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bun: 1.1.7 -> 1.1.8
Date: Tue, 14 May 2024 01:29:53 +0000
Message-ID: <311526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311526
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.description for bun is: Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one

meta.homepage for bun is: https://bun.sh

meta.changelog for bun is: https://bun.sh/blog/bun-v1.1.8

###### Updates performed
- Ran passthru.UpdateScript

###### To inspect upstream changes

- [Compare changes on GitHub](https://github.com/oven-sh/bun/compare/bun-v1.1.7...bun-v1.1.8)

###### Impact

**Checks done**

---

- built on NixOS
- The tests defined in `passthru.tests`, if any, passed
- found 1.1.8 with grep in /nix/store/ckwisxpv8d8mxpnyga9653wssjk5j8ss-bun-1.1.8
- found 1.1.8 in filename of file in /nix/store/ckwisxpv8d8mxpnyga9653wssjk5j8ss-bun-1.1.8

---

**Rebuild report** (if merged into master) (click to expand)
```
1 total rebuild path(s)

1 package rebuild(s)

First fifty rebuilds by attrpath
bun
```
**Instructions to test this update** (click to expand)
---

Build yourself:
```
nix-build -A bun https://github.com/r-ryantm/nixpkgs/archive/cb854ab475b28005ac59bbd6fe415f8253ac0b08.tar.gz
```
Or:
```
nix build github:r-ryantm/nixpkgs/cb854ab475b28005ac59bbd6fe415f8253ac0b08#bun
```
After you've downloaded or built it, look at the files and if there are any, run the binaries:
```
ls -la /nix/store/ckwisxpv8d8mxpnyga9653wssjk5j8ss-bun-1.1.8
ls -la /nix/store/ckwisxpv8d8mxpnyga9653wssjk5j8ss-bun-1.1.8/bin
```
---

### Pre-merge build results

We have automatically built all packages that will get rebuilt due to
this change.

This gives evidence on whether the upgrade will break dependent packages.
Note sometimes packages show up as _failed to build_ independent of the
change, simply because they are already broken on the target branch.

Result of `nixpkgs-review --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- bun
- helix-gpt

---

###### Maintainer pings

cc @DAlperin @06kellyjac @thilobillerbeck @cdmistman @coffee-is-power for [testing](https://github.com/ryantm/nixpkgs-update/blob/main/doc/nixpkgs-maintainer-faq.md#r-ryantm-opened-a-pr-for-my-package-what-do-i-do).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311526
base-commit: 1bf2c8b095c22b02eb11bcc732568336bc3c70a5
