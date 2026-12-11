From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] renode-dts2repl: 0-unstable-2026-12-01 -> 0-unstable-2026-12-10
Date: Fri, 11 Dec 2026 16:25:25 +0000
Message-ID: <600894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600894
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump renode-dts2repl to the latest antmicro/dts2repl master commit (65c6103, 2026-12-10).

Changes: https://github.com/antmicro/dts2repl/compare/e0c6e26ef9251635405d61b1d878fb29f3acc0eb...65c610379a9c3b5dfdf11c1736da955299b4d907

Upstream changes are model and overlay updates only (Microchip PIC32CZ/PIC64GX/MPFS clock drivers, Andes local memory controller, fsl usbphy, semihosting UART fix). No CLI or dependency changes.

Package check:
- `dts2repl --help` runs.
- A sample Cortex-M4 .dts (SRAM, NVIC, NS16550 UART) converts to a valid .repl.

AI use: this change was prepared with Claude Code (claude-opus-5-5) and reviewed by the author.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Tested on x86_64-linux only.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600894
base-commit: d3d414c658007b98bfd996345dfa3f7b0ce8f916
