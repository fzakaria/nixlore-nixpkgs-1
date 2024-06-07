From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.{idea,pycharm}-community-src: 2023.3.2 -> 2024.1.2
Date: Fri, 07 Jun 2024 23:51:22 +0000
Message-ID: <318135.patch.53b628d25889@nixpkgs.nixlore.dev>
In-Reply-To: <318135@nixpkgs.nixlore.dev>
References: <318135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318135/commits/53b628d25889e43068553dc6d1f2cc4dab96682b
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/disable-sbom-generation.patch     |    4 +-
 .../jetbrains/patches/no-download.patch       |  107 +-
 .../restarter-no-static-crt-override.patch    |    9 -
 .../jetbrains/source/brokenPlugins.json       |    2 +-
 .../editors/jetbrains/source/build.nix        |    6 +-
 .../editors/jetbrains/source/default.nix      |   20 +-
 .../source/idea_maven_artefacts.json          | 4127 ++++++++---------
 7 files changed, 2034 insertions(+), 2241 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch

[nixlore: this patch is 5053274 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch b/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch b/pkgs/applications/editors/jetbrains/patches/restarter-no-static-crt-override.patch
diff --git a/pkgs/applications/editors/jetbrains/source/brokenPlugins.json b/pkgs/applications/editors/jetbrains/source/brokenPlugins.json
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/53b628d25889e43068553dc6d1f2cc4dab96682b.patch
