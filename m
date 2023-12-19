From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.{idea,pycharm}-community-src: 2023.2.2 -> 2023.3.2
Date: Tue, 19 Dec 2023 13:57:37 +0000
Message-ID: <275418.patch.21d257ee5be8@nixpkgs.nixlore.dev>
In-Reply-To: <275418@nixpkgs.nixlore.dev>
References: <275418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275418/commits/21d257ee5be8b736f944cfc60dea5ff7ce8360b1
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/disable-sbom-generation.patch     |   11 +
 .../jetbrains/patches/no-download.patch       |   45 +-
 .../jetbrains/patches/pycharm-build-fix.patch |   41 -
 .../restarter-no-static-crt-override.patch    |    9 +
 pkgs/applications/editors/jetbrains/readme.md |    8 +-
 .../jetbrains/source/brokenPlugins.json       |    2 +-
 .../editors/jetbrains/source/build.nix        |   22 +-
 .../editors/jetbrains/source/default.nix      |   18 +-
 .../source/idea_maven_artefacts.json          | 4258 ++++++++---------
 9 files changed, 2005 insertions(+), 2409 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/pycharm-build-fix.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch

[nixlore: this patch is 4402733 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch b/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/pycharm-build-fix.patch b/pkgs/applications/editors/jetbrains/patches/pycharm-build-fix.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch b/pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
diff --git a/pkgs/applications/editors/jetbrains/source/brokenPlugins.json b/pkgs/applications/editors/jetbrains/source/brokenPlugins.json
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/21d257ee5be8b736f944cfc60dea5ff7ce8360b1.patch
