From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] various: fix cross / strictDeps build
Date: Thu, 02 Jan 2025 14:38:29 +0000
Message-ID: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All done in one PR since the fixes are straight-forward mostly. Let me know if I should split the changes into multiple PRs.

ref. #178468

## Things done

- Built on platform(s)
  - [x] x86_64-linux: regular and cross to aarch64 (where possible)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370256
base-commit: 25682a62b655ade4a5cf2a344251ab316c7c3bb5
