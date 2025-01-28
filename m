From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lcov: fix and enable strictDeps
Date: Tue, 28 Jan 2025 17:18:23 +0000
Message-ID: <377596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377596
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes regular strictDeps build, ref. #178468

Cross is broken due to dependencies.

## Things done

- Built on platform(s)
  - [x] x86_64-linux. `$out/bin/*` all have correct shebangs
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/377596
base-commit: ac24885fb5e9b15729a5fa78f14cfe159e5a86ec
