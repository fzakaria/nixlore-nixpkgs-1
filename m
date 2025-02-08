From: "marwing" <marwing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: renovate
Date: Sat, 08 Feb 2025 15:38:25 +0000
Message-ID: <380391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380391
X-GitHub-Login: marwing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs#renovate`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288086935

### Relevant log output

```console
error: builder for '/nix/store/jdiad15smz4lv18qxfz92syhab8sz6kc-renovate-39.153.1.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/is-weakmap points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/is-weakmap@2.0.2/node_modules/is-weakmap
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/browserslist points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/browserslist@4.24.4/node_modules/browserslist
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/skin-tone points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/skin-tone@2.0.0/node_modules/skin-tone
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/micromark-factory-title points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/micromark-factory-title@2.0.1/node_modules/micromark-factory-title
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/crypto-random-string points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/crypto-random-string@4.0.0/node_modules/crypto-random-string
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/git-log-parser points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/git-log-parser@1.2.1/node_modules/git-log-parser
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/deep-is points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/deep-is@0.1.4/node_modules/deep-is
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/word-wrap points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/word-wrap@1.2.5/node_modules/word-wrap
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/dedent points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/dedent@1.5.3/node_modules/dedent
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/commondir points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/commondir@1.0.1/node_modules/commondir
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/lodash.flattendeep points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/lodash.flattendeep@4.4.0/node_modules/lodash.flattendeep
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/jest-config points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/jest-config@29.7.0_@types+node@22.10.9_ts-node@10.9.2_@swc+core@1.10.9_@types+node@22.10.9_typescript@5.7.3_/node_modules/jest-config
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/micromark-util-classify-character points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/micromark-util-classify-character@2.0.1/node_modules/micromark-util-classify-character
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/hook-std points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/hook-std@3.0.0/node_modules/hook-std
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/figures points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/figures@6.1.0/node_modules/figures
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/test-exclude points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/test-exclude@6.0.0/node_modules/test-exclude
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/istanbul-lib-instrument points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/istanbul-lib-instrument@6.0.3/node_modules/istanbul-lib-instrument
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/object-assign points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/object-assign@4.1.1/node_modules/object-assign
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/safe-push-apply points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/safe-push-apply@1.0.0/node_modules/safe-push-apply
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/pure-rand points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/pure-rand@6.1.0/node_modules/pure-rand
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/emittery points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/emittery@0.13.1/node_modules/emittery
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/tapable points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/tapable@2.2.1/node_modules/tapable
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/import-local points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/import-local@3.2.0/node_modules/import-local
       > ERROR: noBrokenSymlinks: the symlink /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/node_modules/devlop points to a missing target /nix/store/82rc8rk2dwlymm05spga8cjx1kj0dkji-renovate-39.153.1/lib/node_modules/renovate/node_modules/.pnpm/devlop@1.1.0/node_modules/devlop
       > ERROR: noBrokenSymlinks: found 402 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/jdiad15smz4lv18qxfz92syhab8sz6kc-renovate-39.153.1.drv'.
```

### Additional context

Likely fallout from https://github.com/NixOS/nixpkgs/pull/370750

I have successfully overlaid this locally to fix my system using:
```nix
  renovate = super.renovate.overrideAttrs {
    dontCheckForBrokenSymlinks = true;
  };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250131.e2807b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s4vh5azj1589rlxqcrhbxm6jv8j8ag8a-source`

### Notify maintainers

@NyCodeGHG @natsukium 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380391
