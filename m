From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.{idea,pycharm}-community-src: 2024.3.1.1 -> 2025.1.1.1
Date: Sat, 26 Apr 2025 15:13:48 +0000
Message-ID: <402057.patch.57192137c650@nixpkgs.nixlore.dev>
In-Reply-To: <402057@nixpkgs.nixlore.dev>
References: <402057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402057/commits/57192137c65017c5ddf75ac503af265b7fd412e8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/patches/no-download.patch       |   14 +-
 .../editors/jetbrains/source/build.nix        |   41 +-
 .../source/idea_maven_artefacts.json          | 3101 ++++++++++-------
 .../editors/jetbrains/source/ides.json        |   20 +-
 .../source/pycharm_maven_artefacts.json       | 3101 ++++++++++-------
 5 files changed, 3665 insertions(+), 2612 deletions(-)

[nixlore: this patch is 593562 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/ides.json b/pkgs/applications/editors/jetbrains/source/ides.json
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/57192137c65017c5ddf75ac503af265b7fd412e8.patch
