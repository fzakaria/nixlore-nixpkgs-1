From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgs.signal-desktop
Date: Tue, 24 Jun 2025 16:57:04 +0000
Message-ID: <419625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419625
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Having `pkgs.signal-desktop` in your config causes this problem, as Signal Desktop fails to build.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
ERROR at //build/toolchain/siso.gni:10:5: Unknown function.
if (path_exists("/usr/bin/gcert") ||  # linux
    ^----------
See //build/toolchain/rbe.gni:8:1: whence it was imported.
import("//build/toolchain/siso.gni")
^----------------------------------
See //build/config/linux/pkg_config.gni:6:1: whence it was imported.
import("//build/toolchain/rbe.gni")
^---------------------------------
See //BUILD.gn:24:1: whence it was imported.
import("//build/config/linux/pkg_config.gni")
^-------------------------------------------

error: builder for '/nix/store/qyyjckvpivsi5zv8rlchbcpw9cwjl7sj-signal-webrtc-refs-tags-7103d.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/rw921f08vfarrxnzdi9bimgfd2qg1i57-ringrtc-2.53.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v3qvv9q1p9qi3j7ipsxdk6qw23pvgb89-signal-desktop-7.58.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilmnv668p91wnq3wxcsw4i0gh4ni6bg3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jk68l2m6vsb9wbvmvyxcwn6pcwbkxnhs-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n3fxslqck2knrcnp2pghkjl5q8mrvdm7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2m1an0yyiwsz51cf3aa2c7v3scq0fyi9-nixos-system-nixos-25.05.804570.c7ab75210cb8.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.804570.c7ab75210cb8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/aj312mhdmvjxjhky3cxxmxa13jx4mzh6-nixos-25.05/nixos`

### Notify maintainers

[Marcin Serwin](https://github.com/marcin-serwin) <[marcin@serwin.dev](mailto:marcin@serwin.dev)>
[teutat3s](https://github.com/teutat3s) <[teutates@mailbox.org](mailto:teutates@mailbox.org)>

@marcin-serwin
@teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419625
