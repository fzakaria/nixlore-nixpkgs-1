From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] xfce.thunar-media-tags-plugin: 0.4.0 -> 0.5.0
Date: Tue, 31 Dec 2024 14:49:55 +0000
Message-ID: <369692.patch.978bbf27daba@nixpkgs.nixlore.dev>
In-Reply-To: <369692@nixpkgs.nixlore.dev>
References: <369692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369692/commits/978bbf27dabaac39d87a9e4ae8196833b7dd0bdb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin/-/compare/thunar-media-tags-plugin-0.4.0...thunar-media-tags-plugin-0.5.0
---
 pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix b/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
index a69eb7cd1e86..586498da7dbd 100644
--- a/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
@@ -5,7 +5,6 @@
   gtk3,
   thunar,
   libxfce4util,
-  intltool,
   gettext,
   taglib,
 }:
@@ -13,13 +12,12 @@
 mkXfceDerivation {
   category = "thunar-plugins";
   pname = "thunar-media-tags-plugin";
-  version = "0.4.0";
+  version = "0.5.0";
   odd-unstable = false;
 
-  sha256 = "sha256-2WA7EtDmNl8XP0wK00iyQcSqV3mnfHNJZTKhBJ/YWPQ=";
+  sha256 = "sha256-71YBA1deR8aV8hoZ4F0TP+Q5sdcVQAB9n3B+pcpJMSQ=";
 
   nativeBuildInputs = [
-    intltool
     gettext
   ];
 
