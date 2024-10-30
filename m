From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 30 Oct 2024 17:07:51 +0000
Message-ID: <352419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cont of https://github.com/NixOS/nixpkgs/pull/333012

- **qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`**
- **qt6.wrapQtAppsNoGuiHook: init**
- **qt6.qtwayland: set meta.{platforms,badPlatforms}**
- **doc/qt: mention wrapQtAppsNoGuiHook**
- **qtbase-setup-hook: add wrapQtAppsNoGuiHook to error message**
- **deepin.dde-application-manager: use wrapQtAppsNoGuiHook to avoid propagating qtwayland**
- **pineapple-pictures: let wrapQtAppsHook propagate qtwayland**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352419
base-commit: b2a0e3125e8b373ee2d6480ebd3b8f5c20080796
