From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ripgrep: fix Windows build and set meta.platforms
Date: Sun, 02 Feb 2025 22:31:01 +0000
Message-ID: <378959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378959
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting `staging-next` to avoid merge conflicts

## Things done

- Built on platform(s)
  - [x] x86_64-linux: and `pkgsCross.mingwW64.ripgrep`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378959
base-commit: 63d8d3ccbaa3a7996775c8dd9ef9e1dbde6eae2b
