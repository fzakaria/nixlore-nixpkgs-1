From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unityhub
Date: Fri, 20 Jun 2025 13:59:26 +0000
Message-ID: <418451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418451
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to run sudo nixos-rebuild switch with unityhub included as a package

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/xn8y38dsc26cs2bbh6ylnhnj95fnagd6-gconf-3.2.6.drv' failed with exit code 127;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rf8vbdgdsbv05vnn0cbwcvpqck45b3jk-GConf-3.2.6.tar.xz
       > source root is GConf-3.2.6
       > setting SOURCE_DATE_EPOCH to timestamp 1358820019 of file "GConf-3.2.6/ChangeLog"
       > Running phase: patchPhase
       > /nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux/setup: line 269: 2to3: command not found
       For full logs, run:
         nix log /nix/store/xn8y38dsc26cs2bbh6ylnhnj95fnagd6-gconf-3.2.6.drv
error: 1 dependencies of derivation '/nix/store/vdw9wsncq09gxwm271snf2bbkz99ij72-unityhub-fhs-env-3.12.1-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k46ci71llsm2d7hmff632xcrkf2bk4ri-unityhub-fhs-env-3.12.1-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gbak0vgqc86r3ad746bz307rqjb9g4zp-unityhub-fhs-env-3.12.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/why3iffl5nn7gp7lk1lbd12xallydfb6-unityhub-3.12.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8d5aahsp8hf82ljij44lw9za7y49pgj3-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4xm5lh48kxmy4m1fhi8lf8yjlmic89a7-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a0rbhbwdxdyjfxmzgqgfs83p9vf6dwwh-unityhub-3.12.1-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/msfrz9jq6f1qh8hrjl58qpz3r23sdzpk-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2y84x2831121vslgl4z9kklqkdcj149z-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/02h5a3c77x6y43i9yg3y4c72dkh0x4qk-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9jqnvd1nkrj1kcxlcbb5v2wmh0iawpjq-nixos-system-vyasapura-25.11.20250619.08f2208.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/ryann/nix_configs#nixosConfigurations."vyasapura".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@tesq0 @huantianad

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418451
