From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/48] MATE 1.28
Date: Thu, 15 Feb 2024 14:46:25 +0000
Message-ID: <289062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289062
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the MATE desktop to 1.28

... and fixes #176089 as this rewrites caja-with-extensions and this is now installed by default.

**Status (2024-03-12):**

- ~~There is an known issue that `mate-panel --replace` crashes the panel~~. Fixed in mate-desktop 1.28.2.
- I pushed the mate-wayland-session packaging, **please check the [release notes (in this PR)](https://github.com/NixOS/nixpkgs/pull/289062/files)** for details.

**General ideas:**

- Enable wayland support when possible. 
- As a result of above, we are also enabling in-process support, **which means the applets are not provided as executables**.
- Stay on autotools for now before meson files are properly disted and cause no regressions.

**Useful links:**

- https://pub.mate-desktop.org/rss.xml
- https://pub.mate-desktop.org/releases/1.28/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289062
base-commit: ef4a46d82e5aecfa069d00e81207dcbb8be4602c
