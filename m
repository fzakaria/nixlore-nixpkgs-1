From: "preiter93" <preiter93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wireman: init at 0.6.0
Date: Sun, 06 Dec 2026 16:20:09 +0000
Message-ID: <598363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598363
X-GitHub-Login: preiter93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206162009.r9SOct-dxgq6DXV8pfVpeAl1djpAwwjy4cUR04Lenlo@z>

wireman is a terminal UI client for gRPC that supports unary and streaming methods. It also comes with a CLI and an MCP server for AI agents.

Homepage: https://github.com/preiter93/wireman

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598363
base-commit: b33ef3c24597ad408bb7aa2f837815bbafd260aa
