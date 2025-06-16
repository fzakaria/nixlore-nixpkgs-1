From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Mon, 16 Jun 2025 16:41:13 +0000
Message-ID: <417132.c2977321346@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-2977321346
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417132 --package tests.stdenv.rejectedHashes --package tests.stdenv.hooks --package tests.stdenv.test-inputDerivation-fixed-output --package tests.stdenv.test-concat-to --package tests.stdenv.override --package tests.stdenv.test-cc-wrapper-substitutions --package tests.stdenv.test-inputDerivation --package tests.stdenv.recurseForDerivations --package tests.stdenv.test-concat-strings-sep --package tests.stdenv.test-prepend-append-to-var --package tests.stdenv.test-env-derivation --package tests.stdenv.overrideDerivation --package tests.stdenv.test-structured-env-attrset --package tests.stdenv.test-env-attrset --package tests.stdenv.structuredAttrsByDefault --package tests.stdenv.outputs-no-out`
Commit: `4a42314f724525d77499f3d6be39bcd5db3fdd6b`

---
### `x86_64-linux`

  :white_check_mark: 80 packages built:

- tests.stdenv.hooks.compress-man-pages
- tests.stdenv.hooks.make-symlinks-relative
- tests.stdenv.hooks.make-symlinks-relative.man (tests.stdenv.hooks.make-symlinks-relative.man.man)
- tests.stdenv.hooks.move-docs
- tests.stdenv.hooks.move-lib64
- tests.stdenv.hooks.move-sbin
- tests.stdenv.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- tests.stdenv.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- tests.stdenv.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- tests.stdenv.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- tests.stdenv.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- tests.stdenv.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- tests.stdenv.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- tests.stdenv.hooks.no-broken-symlinks.pass-valid-symlink-relative
- tests.stdenv.hooks.patch-shebangs
- tests.stdenv.hooks.prune-libtool-files
- tests.stdenv.hooks.reproducible-builds
- tests.stdenv.hooks.set-source-date-epoch-to-latest
- tests.stdenv.outputs-no-out
- tests.stdenv.structuredAttrsByDefault.hooks.compress-man-pages
- tests.stdenv.structuredAttrsByDefault.hooks.make-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.make-symlinks-relative.man (tests.stdenv.structuredAttrsByDefault.hooks.make-symlinks-relative.man.man)
- tests.stdenv.structuredAttrsByDefault.hooks.move-docs
- tests.stdenv.structuredAttrsByDefault.hooks.move-lib64
- tests.stdenv.structuredAttrsByDefault.hooks.move-sbin
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs
- tests.stdenv.structuredAttrsByDefault.hooks.prune-libtool-files
- tests.stdenv.structuredAttrsByDefault.hooks.reproducible-builds
- tests.stdenv.structuredAttrsByDefault.hooks.set-source-date-epoch-to-latest
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info (tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info.info, tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.info.man)
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man (tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man.info, tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions.man.man)
- tests.stdenv.structuredAttrsByDefault.test-concat-strings-sep
- tests.stdenv.structuredAttrsByDefault.test-concat-to
- tests.stdenv.structuredAttrsByDefault.test-golden-example-structuredAttrs
- tests.stdenv.structuredAttrsByDefault.test-prepend-append-to-var
- tests.stdenv.structuredAttrsByDefault.test-structured-env-attrset
- tests.stdenv.test-cc-wrapper-substitutions
- tests.stdenv.test-cc-wrapper-substitutions.info (tests.stdenv.test-cc-wrapper-substitutions.info.info, tests.stdenv.test-cc-wrapper-substitutions.info.man)
- tests.stdenv.test-cc-wrapper-substitutions.man (tests.stdenv.test-cc-wrapper-substitutions.man.info, tests.stdenv.test-cc-wrapper-substitutions.man.man)
- tests.stdenv.test-concat-strings-sep
- tests.stdenv.test-concat-to
- tests.stdenv.test-env-attrset
- tests.stdenv.test-env-derivation
- tests.stdenv.test-inputDerivation
- tests.stdenv.test-inputDerivation-fixed-output
- tests.stdenv.test-prepend-append-to-var
- tests.stdenv.test-structured-env-attrset
