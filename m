From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.gtk4-desktop-icons-ding-ng: update the patch
Date: Wed, 29 Jan 2025 10:13:32 +0000
Message-ID: <377717.patch.7828ef4e7e93@nixpkgs.nixlore.dev>
In-Reply-To: <377717@nixpkgs.nixlore.dev>
References: <377717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377717/commits/7828ef4e7e93c0d69faa8885867c4bcf9e11abc8
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gtk4-ding_at_smedius.gitlab.com.patch                     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
index 8e40102526eb..e474c808fe9f 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
@@ -1,7 +1,7 @@
 diff --git a/app/ding.js b/app/ding.js
 index 1062bc7..c312d48 100755
---- a/app/ding.js
-+++ b/app/ding.js
+--- a/app/adw-ding.js
++++ b/app/adw-ding.js
 @@ -1,4 +1,4 @@
 -#!/usr/bin/env -S gjs -m
 +#!@gjs@/bin/gjs -m
