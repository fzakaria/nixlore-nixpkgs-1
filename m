From: "AiroPi" <AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whatsapp-for-mac: 2.26.40.20 -> 2.26.48.19
Date: Fri, 04 Dec 2026 08:41:14 +0000
Message-ID: <597418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597418
X-GitHub-Login: AiroPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204084114.39aeIw0sKeCMyhtOl_RH2EVfxlum2YQHfZY3SwyDYmw@z>

Closes: #588591

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
```
nix-update whatsapp-for-mac --use-update-script --review --build
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- whatsapp-for-mac

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597418
base-commit: f104b638f5c69e0a1fe5deefb714c841d9aaf1d5
