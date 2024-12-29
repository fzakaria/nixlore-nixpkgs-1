From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libftdi: fix cross-compile
Date: Sun, 29 Dec 2024 14:55:14 +0000
Message-ID: <369149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369149
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libusb-config is required. Putting it in nativeBuildInputs won't work since it depends on having the correct hostPlatform set.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: regular and cross to aarch64
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369149
base-commit: 9bb668a7036c2ec6b2ca4234c6940c9b2df32049
