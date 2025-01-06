From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firebird_4: fix strictDeps build
Date: Mon, 06 Jan 2025 14:43:27 +0000
Message-ID: <371462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371462
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unzip is only used at build time.

Cross-compile is still broken due to `checking for /proc/self/maps... configure: error: cannot check for file existence when cross compiling`.

ref. #178468

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371462
base-commit: 2b6b141ce264fd3e5eeb96be2ca2ed53f8ede0d7
