From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deepin.deepin-pdfium: fix strictDeps build
Date: Fri, 17 Jan 2025 07:53:40 +0000
Message-ID: <374478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374478
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes regular strictDeps build, ref. #178468
Cross broken due to qmake just not cooperating.

It is a bit odd that the library depends both on openjpeg and libjpeg.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374478
base-commit: 467ac0eb5ef0985180537277092ad452ed078f09
