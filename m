From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mudlet: fix strictDeps build
Date: Sun, 12 Jan 2025 14:44:47 +0000
Message-ID: <373208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373208
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua is required to generate some JSON files. Reuse the `luaEnv` for simplicity. (Cross-build is broken anyway due to Qt.)
ref. #178468

Previous failing build log: https://paste.fliegendewurst.eu/fLeEEb.log

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373208
base-commit: 3c4f91e93e50ac3f012a9953bfb8f8183ce98e38
