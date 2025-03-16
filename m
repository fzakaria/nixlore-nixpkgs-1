From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] factorio: 2.0.22 -> 2.0.23
Date: Sun, 16 Mar 2025 14:02:41 +0000
Message-ID: <390392.patch.bfde20f4e3a6@nixpkgs.nixlore.dev>
In-Reply-To: <390392@nixpkgs.nixlore.dev>
References: <390392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390392/commits/bfde20f4e3a63a4b32267cefb17170ec40b219da
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 345ee0e6ca177e87866ea59bb06c205c9d90a5da)
---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index f230733a6d14..a39fbc165c7f 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.22.tar.xz"
+          "factorio_linux_2.0.23.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.22.tar.xz",
+        "name": "factorio_alpha_x64-2.0.23.tar.xz",
         "needsAuth": true,
-        "sha256": "469fb0bd5e6a30e9a282ca0b4522e1cfc514f5726b8e1b1f3b7b4bc1003d6ca3",
+        "sha256": "3a3f27a5364d33896c8b35d352d0d2d6086b4ba98627eda71b26e57127309bfb",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.22/alpha/linux64",
-        "version": "2.0.22"
+        "url": "https://factorio.com/get-download/2.0.23/alpha/linux64",
+        "version": "2.0.23"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.21.tar.xz"
+          "factorio_linux_2.0.23.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.21.tar.xz",
+        "name": "factorio_alpha_x64-2.0.23.tar.xz",
         "needsAuth": true,
-        "sha256": "275e0d78d0671da28cf1fbc8d07c99239600ba2fe475ea49ce93436258cf6901",
+        "sha256": "3a3f27a5364d33896c8b35d352d0d2d6086b4ba98627eda71b26e57127309bfb",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.21/alpha/linux64",
-        "version": "2.0.21"
+        "url": "https://factorio.com/get-download/2.0.23/alpha/linux64",
+        "version": "2.0.23"
       }
     },
     "demo": {
@@ -51,51 +51,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.22.tar.xz"
+          "factorio-space-age_linux_2.0.23.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.22.tar.xz",
+        "name": "factorio_expansion_x64-2.0.23.tar.xz",
         "needsAuth": true,
-        "sha256": "67ae6c12897519e9d6851b045a5bf6f7fc15c08b4d927832959399492ab18dde",
+        "sha256": "8c6bb2c3afd198b8d5e1042f2babcb2db2d55645d1e84d9cfbba77cd83ae9e6a",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.22/expansion/linux64",
-        "version": "2.0.22"
+        "url": "https://factorio.com/get-download/2.0.23/expansion/linux64",
+        "version": "2.0.23"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.21.tar.xz"
+          "factorio-space-age_linux_2.0.23.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.21.tar.xz",
+        "name": "factorio_expansion_x64-2.0.23.tar.xz",
         "needsAuth": true,
-        "sha256": "55a55ae2bca596b8f4a2b8f72deb543d9b494d8f030f394efa4fd6d9bb0a9802",
+        "sha256": "8c6bb2c3afd198b8d5e1042f2babcb2db2d55645d1e84d9cfbba77cd83ae9e6a",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.21/expansion/linux64",
-        "version": "2.0.21"
+        "url": "https://factorio.com/get-download/2.0.23/expansion/linux64",
+        "version": "2.0.23"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.22.tar.xz",
-          "factorio_headless_x64_2.0.22.tar.xz"
+          "factorio-headless_linux_2.0.23.tar.xz",
+          "factorio_headless_x64_2.0.23.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.22.tar.xz",
+        "name": "factorio_headless_x64-2.0.23.tar.xz",
         "needsAuth": false,
-        "sha256": "14c3eea7600fbe7f35bca52fe4c277e8f5e23b34c35ebebaa46c6752c750cb85",
+        "sha256": "e819fc9ad6df061bf9d4bffc91988dd18d0e3982c8b1c22c0525d78bda3ef216",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.22/headless/linux64",
-        "version": "2.0.22"
+        "url": "https://factorio.com/get-download/2.0.23/headless/linux64",
+        "version": "2.0.23"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.21.tar.xz",
-          "factorio_headless_x64_2.0.21.tar.xz"
+          "factorio-headless_linux_2.0.23.tar.xz",
+          "factorio_headless_x64_2.0.23.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.21.tar.xz",
+        "name": "factorio_headless_x64-2.0.23.tar.xz",
         "needsAuth": false,
-        "sha256": "1d6d2785006d6a8d9d5fdcdaa7097a189ec35ba95f3521025dc4e046f7a1398e",
+        "sha256": "e819fc9ad6df061bf9d4bffc91988dd18d0e3982c8b1c22c0525d78bda3ef216",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.21/headless/linux64",
-        "version": "2.0.21"
+        "url": "https://factorio.com/get-download/2.0.23/headless/linux64",
+        "version": "2.0.23"
       }
     }
   }
