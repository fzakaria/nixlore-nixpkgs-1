From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gnomeExtensions.gtk4-desktop-icons-ng-ding: Fix patch
Date: Mon, 23 Sep 2024 07:41:04 +0000
Message-ID: <343905.patch.97a56ddb7e67@nixpkgs.nixlore.dev>
In-Reply-To: <343905@nixpkgs.nixlore.dev>
References: <343905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343905/commits/97a56ddb7e674aa4ef0361d68da6aaa8420f2b0b
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/smedius/desktop-icons-ng/-/commit/9079ac663bc33421a489dab2db231f990105bdd5

This unbreaks nixosTests.gnome-extensions.
---
 .../gtk4-ding_at_smedius.gitlab.com.patch              | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
index 2d9f6291c5a1..8e40102526eb 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
@@ -1,13 +1,3 @@
-diff --git a/app/createThumbnail.js b/app/createThumbnail.js
-index d070248..f0c2def 100755
---- a/app/createThumbnail.js
-+++ b/app/createThumbnail.js
-@@ -1,4 +1,4 @@
--#!/usr/bin/gjs
-+#!@gjs@/bin/gjs
- 
- /* DING: Desktop Icons New Generation for GNOME Shell
-  *
 diff --git a/app/ding.js b/app/ding.js
 index 1062bc7..c312d48 100755
 --- a/app/ding.js
