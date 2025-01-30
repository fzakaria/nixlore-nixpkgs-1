From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: add missing patch for musl
Date: Thu, 30 Jan 2025 21:41:54 +0000
Message-ID: <378128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378128
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems required since v257

See https://github.com/systemd/systemd/issues/35755 (note: the bug was reported against glibc < 2.34 but it seemingly applies for musl too)

## Things done

- Built on platform(s)
  - [x] x86_64-linux: `pkgsMusl.systemd`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378128
base-commit: 16c23be6858a2d57a9fab0597f047dde7611fac6
