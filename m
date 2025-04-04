From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openterface-qt: 0.2.0 -> 0.3.1, generate language files via lrelease
Date: Fri, 04 Apr 2025 12:46:16 +0000
Message-ID: <396022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396022
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated openterface-qt: 0.2.0 -> 0.3.1 
- Added `qt6.qttools` to `nativeBuildInputs` to make `lrelease` available  
- Executed `lrelease openterfaceQT.pro` in `preBuild` phase

Maintainer: @wlcx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396022
base-commit: aa44c348cbcbdada46a649642eb622bf605de3cf
