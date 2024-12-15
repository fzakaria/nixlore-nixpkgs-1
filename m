From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Sun, 15 Dec 2024 00:41:22 +0000
Message-ID: <365270.patch.931f75bf1d13@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270/commits/931f75bf1d13e5508f1d26c27098986771006f49
X-GitHub-Login: alexnils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/bump-jackson-core-in-source.patch |   11 +
 .../jetbrains/patches/no-download.patch       |   30 +-
 .../jetbrains/source/brokenPlugins.json       |    2 +-
 .../editors/jetbrains/source/build.nix        |   52 +-
 .../editors/jetbrains/source/build_maven.py   |    7 +-
 .../editors/jetbrains/source/default.nix      |   26 +-
 .../source/idea_maven_artefacts.json          | 4465 ++++++------
 .../source/pycharm_maven_artefacts.json       | 6262 +++++++++++++++++
 8 files changed, 8484 insertions(+), 2371 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source.patch
 create mode 100644 pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

[nixlore: this patch is 5829883 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source.patch b/pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/source/brokenPlugins.json b/pkgs/applications/editors/jetbrains/source/brokenPlugins.json
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/931f75bf1d13e5508f1d26c27098986771006f49.patch
