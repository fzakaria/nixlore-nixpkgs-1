From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_factorio:_2.0.20_=E2=86=92_2.0.21,_factorio-experim?= =?utf-8?q?ental:_2.0.20_=E2=86=92_2.0.22_(#359574)?=
Date: Sun, 16 Mar 2025 14:02:40 +0000
Message-ID: <390392.patch.104f48beccd9@nixpkgs.nixlore.dev>
In-Reply-To: <390392@nixpkgs.nixlore.dev>
References: <390392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390392/commits/104f48beccd9d32d375a826d647b06d65de426e6
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

factorio: 2.0.20 → 2.0.22

As produced by `factorio.updateScript`

(cherry picked from commit 074e9f773b26e5170e746124e78936e2b1cdc57e)
---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index eafd273d20ce..f230733a6d14 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.20.tar.xz"
+          "factorio_linux_2.0.22.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.20.tar.xz",
+        "name": "factorio_alpha_x64-2.0.22.tar.xz",
         "needsAuth": true,
-        "sha256": "999247294680f67b29ea4758014e8337069dccc19f8f3808a99f45d8213972b0",
+        "sha256": "469fb0bd5e6a30e9a282ca0b4522e1cfc514f5726b8e1b1f3b7b4bc1003d6ca3",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/alpha/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.22/alpha/linux64",
+        "version": "2.0.22"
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
+          "factorio-space-age_linux_2.0.22.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.20.tar.xz",
+        "name": "factorio_expansion_x64-2.0.22.tar.xz",
         "needsAuth": true,
-        "sha256": "cbc6e70985295b078fec8b9ce759fbf8a68ac157fcc7bbead934a9c3108d997f",
+        "sha256": "67ae6c12897519e9d6851b045a5bf6f7fc15c08b4d927832959399492ab18dde",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/expansion/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.22/expansion/linux64",
+        "version": "2.0.22"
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
+          "factorio-headless_linux_2.0.22.tar.xz",
+          "factorio_headless_x64_2.0.22.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.20.tar.xz",
+        "name": "factorio_headless_x64-2.0.22.tar.xz",
         "needsAuth": false,
-        "sha256": "c4a901f2f1dbedbb41654560db4c6fab683a30c20334e805d4ef740c0416515a",
+        "sha256": "14c3eea7600fbe7f35bca52fe4c277e8f5e23b34c35ebebaa46c6752c750cb85",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.20/headless/linux64",
-        "version": "2.0.20"
+        "url": "https://factorio.com/get-download/2.0.22/headless/linux64",
+        "version": "2.0.22"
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
