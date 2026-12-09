From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] dxvk_3: dxvk_3: 3.1.1 -> 3.2.1
Date: Wed, 09 Dec 2026 18:41:35 +0000
Message-ID: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184135.mupsS45w7jkDK-fRucMI7HY9JXIFUz0UuPvWD4oSNk4@z>

https://github.com/doitsujin/dxvk/releases/tag/v3.2
https://github.com/doitsujin/dxvk/releases/tag/v3.2.1

Once this is merged, I plan to manually backport the version update to 26.11. The ARM64 and Darwin support depend on changes in unstable, so those won’t be backported.

Darwin testing was several PRs needed for Wine to run on aarch64-darwin:

- https://github.com/NixOS/nixpkgs/pull/599956
- https://github.com/NixOS/nixpkgs/pull/598316
- https://github.com/NixOS/nixpkgs/pull/596152
- https://github.com/NixOS/nixpkgs/pull/594450

Building for ARM64X requires:

- https://github.com/NixOS/nixpkgs/pull/599956

But, I was able to run the FFXIV Evercold Benchmark successfully.

https://github.com/user-attachments/assets/48ba81e2-e25f-4259-9582-29657be9ef12

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599963
base-commit: 4e05b71625b8c789e3093d878c5ed2449a0a6034
