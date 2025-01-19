From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] globulation2: fix strictDeps build, mark cross as broken
Date: Sun, 19 Jan 2025 14:10:45 +0000
Message-ID: <375070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375070
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes regular strictDeps build, ref. #178468

Cross is broken due to scons not really supporting it yet.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: and pkgsi686Linux (not sure that is really cross)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375070
base-commit: 63386f3f6e98a4d81ed503574a0f93ddc6e65929
