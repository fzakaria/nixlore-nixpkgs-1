From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sat, 26 Apr 2025 13:21:55 +0000
Message-ID: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/element-hq/element-call/releases/tag/v0.10.0
```
Executing yarnBerryConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/d2yrghdwzkhbwfxgmm52ic3psln5rm19-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: · Yarn 4.9.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 378ms
➤ YN0000: ┌ Post-resolution validation
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN00028;;: │ element-call@workspace:. doesn't provide @babel/eslint-parser (p727fb), requested by eslint-plugin-matrix-org.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN00028;;: │ element-call@workspace:. doesn't provide @babel/eslint-plugin (pe27ef), requested by eslint-plugin-matrix-org.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN00028;;: │ element-call@workspace:. doesn't provide eslint-plugin-jest (p188e3), requested by eslint-plugin-matrix-org.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN00028;;: │ element-call@workspace:. doesn't provide tslib (p17c88), requested by @livekit/components-core and other dependencies.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN00868;;: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN00868;;: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0058---package_preparation_failedYN00588;;: │ matrix-js-sdk@https://github.com/matrix-org/matrix-js-sdk.git#commit=19b1b901f575755d29d1fe03ca48cbf7c1cae05c: Packing the package failed (exit code 1, logs can be found here: /build/xfs-b6abf383/pack.log)
➤ YN0000: └ Completed in 15s 491ms
➤ YN0000: · Failed with errors in 15s 893ms
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402024
base-commit: f7b8f1b4c50094eb140eef3e3d346b1e6186f463
