From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.{idea,pycharm}-community-src: 2023.3.2 -> 2024.1.3
Date: Fri, 31 May 2024 15:25:52 +0000
Message-ID: <316185.patch.38f447f12954@nixpkgs.nixlore.dev>
In-Reply-To: <316185@nixpkgs.nixlore.dev>
References: <316185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316185/commits/38f447f12954e0f1d192cfbd1b0469736b05e218
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/patches/no-download.patch       |   89 +-
 .../restarter-no-static-crt-override.patch    |    9 -
 .../jetbrains/source/brokenPlugins.json       |    2 +-
 .../editors/jetbrains/source/build.nix        |    7 +-
 .../editors/jetbrains/source/default.nix      |   20 +-
 .../source/idea_maven_artefacts.json          | 3209 ++++++++---------
 6 files changed, 1550 insertions(+), 1786 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch

[nixlore: this patch is 4988138 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch b/pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch
diff --git a/pkgs/applications/editors/jetbrains/source/brokenPlugins.json b/pkgs/applications/editors/jetbrains/source/brokenPlugins.json
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/38f447f12954e0f1d192cfbd1b0469736b05e218.patch
