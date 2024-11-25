From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.0.20 -> 2.0.21
Date: Mon, 25 Nov 2024 14:55:25 +0000
Message-ID: <359022.patch.2d545bfee669@nixpkgs.nixlore.dev>
In-Reply-To: <359022@nixpkgs.nixlore.dev>
References: <359022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359022/commits/2d545bfee669dbe76898b5fece34c63cb5f68379
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index eafd273d20ce..356cb38418ee 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.20.tar.xz"
+          "factorio_linux_2.0.21.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.20.tar.xz",
+        "name": "factorio_alpha_x64-2.0.21.tar.xz",
         "needsAuth": true,
-        "sha256": "999247294680f67b29ea4758014e8337069dccc19f8f3808a99f45d8213972b0",
+        "sha256": "275e0d78d0671da28cf1fbc8d07c99239600ba2fe475ea49ce93436258cf6901",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/alpha/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.21/alpha/linux64",
+        "version": "2.0.21"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.20.tar.xz"
+          "factorio_linux_2.0.21.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.20.tar.xz",
+        "name": "factorio_alpha_x64-2.0.21.tar.xz",
         "needsAuth": true,
-        "sha256": "999247294680f67b29ea4758014e8337069dccc19f8f3808a99f45d8213972b0",
+        "sha256": "275e0d78d0671da28cf1fbc8d07c99239600ba2fe475ea49ce93436258cf6901",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/alpha/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.21/alpha/linux64",
+        "version": "2.0.21"
       }
     },
     "demo": {
@@ -51,51 +51,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.20.tar.xz"
+          "factorio-space-age_linux_2.0.21.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.20.tar.xz",
+        "name": "factorio_expansion_x64-2.0.21.tar.xz",
         "needsAuth": true,
-        "sha256": "cbc6e70985295b078fec8b9ce759fbf8a68ac157fcc7bbead934a9c3108d997f",
+        "sha256": "55a55ae2bca596b8f4a2b8f72deb543d9b494d8f030f394efa4fd6d9bb0a9802",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/expansion/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.21/expansion/linux64",
+        "version": "2.0.21"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.20.tar.xz"
+          "factorio-space-age_linux_2.0.21.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.20.tar.xz",
+        "name": "factorio_expansion_x64-2.0.21.tar.xz",
         "needsAuth": true,
-        "sha256": "cbc6e70985295b078fec8b9ce759fbf8a68ac157fcc7bbead934a9c3108d997f",
+        "sha256": "55a55ae2bca596b8f4a2b8f72deb543d9b494d8f030f394efa4fd6d9bb0a9802",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/expansion/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.21/expansion/linux64",
+        "version": "2.0.21"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.20.tar.xz",
-          "factorio_headless_x64_2.0.20.tar.xz"
+          "factorio-headless_linux_2.0.21.tar.xz",
+          "factorio_headless_x64_2.0.21.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.20.tar.xz",
+        "name": "factorio_headless_x64-2.0.21.tar.xz",
         "needsAuth": false,
-        "sha256": "c4a901f2f1dbedbb41654560db4c6fab683a30c20334e805d4ef740c0416515a",
+        "sha256": "1d6d2785006d6a8d9d5fdcdaa7097a189ec35ba95f3521025dc4e046f7a1398e",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/headless/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.21/headless/linux64",
+        "version": "2.0.21"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.20.tar.xz",
-          "factorio_headless_x64_2.0.20.tar.xz"
+          "factorio-headless_linux_2.0.21.tar.xz",
+          "factorio_headless_x64_2.0.21.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.20.tar.xz",
+        "name": "factorio_headless_x64-2.0.21.tar.xz",
         "needsAuth": false,
-        "sha256": "c4a901f2f1dbedbb41654560db4c6fab683a30c20334e805d4ef740c0416515a",
+        "sha256": "1d6d2785006d6a8d9d5fdcdaa7097a189ec35ba95f3521025dc4e046f7a1398e",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/headless/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.21/headless/linux64",
+        "version": "2.0.21"
       }
     }
   }
