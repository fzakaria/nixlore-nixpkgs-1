From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libsForQt5.maplibre-native-qt: init at 3.0.0
Date: Sun, 27 Oct 2024 03:48:22 +0000
Message-ID: <351558.patch.3b8d5ba32a68@nixpkgs.nixlore.dev>
In-Reply-To: <351558@nixpkgs.nixlore.dev>
References: <351558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351558/commits/3b8d5ba32a68058f992009b99dc14d01a2c6daf2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index d5d6c87f9b47..c1ac5b0f52ee 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -180,6 +180,8 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
 
   maplibre-gl-native = callPackage ../development/libraries/maplibre-gl-native { };
 
+  maplibre-native-qt = callPackage ../development/libraries/maplibre-native-qt { };
+
   maui-core = libsForQt5.callPackage ../development/libraries/maui-core { };
 
   mlt = pkgs.mlt.override {
