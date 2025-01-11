From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] pantheon.switchboard-plug-*: fix strictDeps / cross build
Date: Sat, 11 Jan 2025 14:11:51 +0000
Message-ID: <372938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372938
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. #178468

## Things done

- Built on platform(s)
  - [x] x86_64-linux: and cross to aarch64 (where applicable, since `bamf` and others do not cross-compile)
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372938
base-commit: a3943c931c584ef3fc8c6f5bfdcdabaca2606669
