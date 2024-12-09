From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kanidm_1_3
Date: Mon, 09 Dec 2024 14:41:40 +0000
Message-ID: <363595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363595
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `NIXPKGS_ALLOW_INSECURE=1 nix build github:nixos/nixpkgs#kanidm_1_3 --impure`

## Build log

Build Log
```
error: builder for '/nix/store/xb48plprhbwf7lrcn505w6yxac88ysrj-kanidm-1.3.3.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling wasm-bindgen-futures v0.4.43
       >    Compiling zxcvbn v2.2.2
       >    Compiling webauthn-rs-proto v0.5.0
       >    Compiling gloo-utils v0.1.7
       >    Compiling gloo-events v0.1.2
       >    Compiling enum-iterator-derive v1.4.0
       >    Compiling crossbeam-queue v0.3.11
       >    Compiling rtoolbox v0.0.2
       >    Compiling tokio-openssl v0.6.4
       >    Compiling prettyplease v0.1.25
       >    Compiling gloo-console v0.2.3
       >    Compiling rpassword v7.3.1
       > error: failed to run custom build command for `kanidm_unix_common v1.3.3 (/build/source/unix_integration/common)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/kanidm_unix_common-fb4a144a791538fa/build-script-build` (exit status: 101)
       >   --- stdout
       >   cargo:rerun-if-env-changed=KANIDM_BUILD_PROFILE
       >   cargo:rerun-if-env-changed=KANIDM_BUILD_PROFILE_TOML
       >
       >   --- stderr
       >   thread 'main' panicked at libs/profiles/src/lib.rs:78:29:
       >   Failed to parse profile - release_nixos_x86_64 - YWRtaW5fYmluZF9wYXRoID0gIi9ydW4va2FuaWRtZC9zb2NrIgpjcHVfZmxhZ3MgPSAieDg2XzY0X2xlZ2FjeSIKZGVmYXVsdF9jb25maWdfcGF0aCA9ICIvZXRjL2thbmlkbS9zZXJ2ZXIudG9tbCIKZGVmYXVsdF91bml4X3NoZWxsX3BhdGggPSAiL25peC9zdG9yZS9mMzNraDA4cGE3cG15NGt2c21zaWJkYTQ2c2g0NnM2Ni1iYXNoLWludGVyYWN0aXZlLTUuMnAzNy9iaW4vYmFzaCIKaHRteF91aV9wa2dfcGF0aCA9ICIvbml4L3N0b3JlL2RnZmZnbTZtZDc2NzU5bWpxaml5Y2swZGxtMjM1aTNyLWthbmlkbS0xLjMuMy91aS9ocGtnIgo=
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/xb48plprhbwf7lrcn505w6yxac88ysrj-kanidm-1.3.3.drv'.
```
## Additional context

## Metadata

## Notify maintainers

@adamcstephens
@Flakebi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363595
