From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: 1.11.96 -> 1.11.97
Date: Wed, 16 Apr 2025 07:08:47 +0000
Message-ID: <399088.patch.675d1a9cb9a1@nixpkgs.nixlore.dev>
In-Reply-To: <399088@nixpkgs.nixlore.dev>
References: <399088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399088/commits/675d1a9cb9a100e43ddd24e60bb498c9a5e3147c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.11.97
Full changelog: https://github.com/element-hq/element-desktop/compare/v1.11.96...v1.11.97

(cherry picked from commit 952b8e985491f84219931bfb94b75f43899506c5)
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 6 +++---
 pkgs/by-name/el/element-desktop/package.nix             | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index 6c2c1af2e9c1..732b2cc0676d 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.96";
+  "version" = "1.11.97";
   "hashes" = {
-    "desktopSrcHash" = "sha256-oTU/Pvl4gBp69OrUrXEYXupl0WphsEWt32sB4v6T+gA=";
-    "desktopYarnHash" = "sha256-zMdSA/CkMDXirWZ2uCPTgZ5iErV7rGyR+xcLh9sPDA8=";
+    "desktopSrcHash" = "sha256-4ea5C1I/bdGsy4CxsNB1GWL8RQnJpHr/MbIOB5Z+gFA=";
+    "desktopYarnHash" = "sha256-HI/aRf9pGao8m8z3oA0wdbjDQth3zijJeskV2D+KsgM=";
   };
 }
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 10720891465a..1de6ae997c4e 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -9,7 +9,7 @@
   nodejs,
   fetchYarnDeps,
   jq,
-  electron_34,
+  electron_35,
   element-web,
   sqlcipher,
   callPackage,
@@ -23,7 +23,7 @@ let
   pinData = import ./element-desktop-pin.nix;
   inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
   executableName = "element-desktop";
-  electron = electron_34;
+  electron = electron_35;
   keytar = callPackage ./keytar {
     inherit electron;
   };
