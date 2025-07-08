From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraforming: update all gems to latest versions
Date: Tue, 08 Jul 2025 21:37:51 +0000
Message-ID: <423625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423625
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the `gemset.nix` file for the `terraforming` package, primarily upgrading the versions of multiple AWS SDK-related Ruby gems and their dependencies to much newer releases. It also introduces several new dependencies required by the updated gems. These changes ensure better compatibility, security, and access to new features provided by the AWS SDK ecosystem.

**Upgrades to AWS SDK gems and dependencies:**

* Major version upgrades for core AWS SDK gems such as `aws-sdk-core`, `aws-sdk-ec2`, `aws-sdk-s3`, and many others, bringing them up to date with the latest available versions.

**Addition of new dependencies:**

* Added new gems required by the updated AWS SDKs: `base64`, `bigdecimal`, and `logger`. These are now included in the dependencies list for `aws-sdk-core` and as standalone entries.

**Hash updates for gem sources:**

* Updated the `sha256` hashes for all upgraded gems to match the new versions, ensuring integrity and reproducibility in the Nix build. (all references above)

These changes collectively modernize the dependency set for `terraforming`, improve compatibility with AWS APIs, and address potential security and maintenance issues by using the latest gem releases.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423625
base-commit: 83b67ce288b942d6e1253075303a5decd7a0b00b
