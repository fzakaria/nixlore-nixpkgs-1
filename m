From: "YaroslavKupriyanov" <YaroslavKupriyanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kage: init at 1.0.3
Date: Mon, 07 Dec 2026 16:36:52 +0000
Message-ID: <598820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598820
X-GitHub-Login: YaroslavKupriyanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207163652.hOOUz4oDUbboHvvYGhwnTdyZBwZVuNyD-zFolmsWVQ0@z>

Add Kage v1.0.3 (macOS network stealth and telemetry shield), packaged from the upstream notarized release archive.

Homepage: https://gitlab.com/YKupriyanov/Kage

## Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

Entries that cannot apply to your change may be left unchecked, or removed if your summary reads better without them: a change that does not touch NixOS cannot be tested with a NixOS test.
You are welcome and encouraged to add new entries if they are relevant to your change, e.g. stdenv or specific subsystems testing instructions.
Please keep the section headings and do not remove the template as a whole, even when nothing is checked.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598820
base-commit: 7dee6b01c1dd7fdeb26ef13916b4c10bf1ed64cf
