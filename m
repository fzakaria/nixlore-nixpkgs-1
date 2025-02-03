From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pypy310Packages.cffi: make proper package
Date: Mon, 03 Feb 2025 16:35:17 +0000
Message-ID: <379130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379130
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages, for example brotlicffi, expect to get pycparser when depending on cffi. Make a placeholder package for their benefit.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: `pypy3Packages.brotlicffi`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379130
base-commit: 68392b6bc4c42a2ee585e36b9ed26fd16400bb9f
