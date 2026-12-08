From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] speedify: 16.7.0-12928 -> 17.3.0-12956, add updateScript
Date: Tue, 08 Dec 2026 00:40:36 +0000
Message-ID: <599033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599033
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208004036.ibnWLoHePm5f3eGSg_R6_DzjkzjgzXJILyTtcbG-b5o@z>

16.7.0-12928 has been removed from the apt pool, so it fails to download on fresh machines.

This commit adds an updateScript to find new pkg versions and bump them, which will also be used automatically by the r-ryantm bot in the future, hopefully making it easier to keep on top of versions.

Since I use this daily, add myself as a maintainer. Thanks @GraysonTinker for saving this from oblivion in #520986

AI disclosure: update script was written by Claude, and then tested on my machine by myself.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [X] [NixOS tests] in [nixos/tests].
  - [X] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599033
base-commit: 3bd4cc47fa8dd204636e4e420faa18a670757c5e
