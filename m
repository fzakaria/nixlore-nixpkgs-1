From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] faust2: fix cross / strictDeps build
Date: Fri, 03 Jan 2025 12:56:58 +0000
Message-ID: <370582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370582
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix cross build by moving build-time dependencies to native inputs.

Also fixes regular `strictDeps = true` build, ref. #178468.

Disable PIE in faustPhysicalModeling due to link error, ref. #205031.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370582
base-commit: 5fd60c856eaa68c1ef03aac1e5a91d239a1600c2
