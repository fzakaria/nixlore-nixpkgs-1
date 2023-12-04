From: "Xaver106" <xaver10610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgithg: 22.1.5 -> 23.1.0
Date: Mon, 04 Dec 2023 14:48:16 +0000
Message-ID: <272053.patch.23fbb405ef45@nixpkgs.nixlore.dev>
In-Reply-To: <272053@nixpkgs.nixlore.dev>
References: <272053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272053/commits/23fbb405ef456b143285c9321e486847603c9065
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/smartgithg/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                             | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
index ecef523a0ec8..99ea142aa8e4 100644
--- a/pkgs/applications/version-management/smartgithg/default.nix
+++ b/pkgs/applications/version-management/smartgithg/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "smartgithg";
-  version = "22.1.5";
+  version = "23.1.0";
 
   src = fetchurl {
     url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.gz";
-    sha256 = "sha256-s31sYEC1g7eLMhT9UkmjbBnHePY9wnQPmgGQXgVX4j4=";
+    sha256 = "sha256-6NmF5/otMVEBxjCOZqiQy/E77QTz9K/KbqjOH/+COSw=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4dc0714382d..db204110f291 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35471,7 +35471,7 @@ with pkgs;
   skrooge = libsForQt5.callPackage ../applications/office/skrooge { };
 
   smartgithg = callPackage ../applications/version-management/smartgithg {
-    jre = openjdk11;
+    jre = openjdk17;
   };
 
   smartdeblur = libsForQt5.callPackage ../applications/graphics/smartdeblur { };
