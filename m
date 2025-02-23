From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] darwin.top: 139 -> 139.40.2
Date: Sun, 23 Feb 2025 15:59:11 +0000
Message-ID: <384543.patch.8be86f292264@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/8be86f292264767ced0b47dd3ac23191c6d8d43b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a736ddeaec75f4a3f26d4d7b79bdb64f878d4074)
---
 pkgs/os-specific/darwin/apple-source-releases/top/package.nix | 2 +-
 pkgs/os-specific/darwin/apple-source-releases/versions.json   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/top/package.nix b/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
index f08b9efce1a2..39879988234c 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
@@ -13,7 +13,7 @@ in
 mkAppleDerivation {
   releaseName = "top";
 
-  xcodeHash = "sha256-b7Qv9ks9JmilY9GaEU3/iXoHBNyHRYr4IB0jVf0fYdo=";
+  xcodeHash = "sha256-YeBhEstvPh8IX8ArVc7U8IRU6vqPoOE6kBTqcqZonGc=";
 
   patches = [
     # Upstream removed aarch64 support from the 137 source release, but the removal can be reverted.
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 9488fce386ed..2ffec99f7fb6 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -108,7 +108,7 @@
     "version": "190.0.1"
   },
   "top": {
-    "hash": "sha256-jz7udjXO5INtMHTDDdTUYAc4Tpy8v9nW0401LAHiPpA=",
-    "version": "139"
+    "hash": "sha256-e+k/jE49BMZZ24ge9JCa2ct5f1og6ewWb6U5ZMWdIEc=",
+    "version": "139.40.2"
   }
 }
