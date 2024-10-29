From: "Grayson Head" <grayson@graysonhead.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.0.11 -> 2.0.12
Date: Tue, 29 Oct 2024 18:07:15 +0000
Message-ID: <352154.patch.f97d198250d5@nixpkgs.nixlore.dev>
In-Reply-To: <352154@nixpkgs.nixlore.dev>
References: <352154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352154/commits/f97d198250d5a4098b96709368a0531fe84ea167
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 182570993845..515cd3d66f00 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.11.tar.xz"
+          "factorio_linux_2.0.12.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.11.tar.xz",
+        "name": "factorio_alpha_x64-2.0.12.tar.xz",
         "needsAuth": true,
-        "sha256": "84cc76d9197c274ee73f05f1ceb1895c7c2423ccc3452ac0bdf73cdbfcd4f44e",
+        "sha256": "e7307263990274f673e45df9d839c7754a49e389e80a01a79217dfec5532b104",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.11/alpha/linux64",
-        "version": "2.0.11"
+        "url": "https://factorio.com/get-download/2.0.12/alpha/linux64",
+        "version": "2.0.12"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.11.tar.xz"
+          "factorio_linux_2.0.12.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.11.tar.xz",
+        "name": "factorio_alpha_x64-2.0.12.tar.xz",
         "needsAuth": true,
-        "sha256": "84cc76d9197c274ee73f05f1ceb1895c7c2423ccc3452ac0bdf73cdbfcd4f44e",
+        "sha256": "e7307263990274f673e45df9d839c7754a49e389e80a01a79217dfec5532b104",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.11/alpha/linux64",
-        "version": "2.0.11"
+        "url": "https://factorio.com/get-download/2.0.12/alpha/linux64",
+        "version": "2.0.12"
       }
     },
     "demo": {
@@ -51,51 +51,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.11.tar.xz"
+          "factorio-space-age_linux_2.0.12.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.11.tar.xz",
+        "name": "factorio_expansion_x64-2.0.12.tar.xz",
         "needsAuth": true,
-        "sha256": "6d7754718bd980b27469e2298655abfe3d6ad7d6bd22b765f75bbf23770ab179",
+        "sha256": "6a8a776bc67713bf394c100059ce66e718e46d6bebae0bbc63fd6b3356f461ee",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.11/expansion/linux64",
-        "version": "2.0.11"
+        "url": "https://factorio.com/get-download/2.0.12/expansion/linux64",
+        "version": "2.0.12"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.11.tar.xz"
+          "factorio-space-age_linux_2.0.12.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.11.tar.xz",
+        "name": "factorio_expansion_x64-2.0.12.tar.xz",
         "needsAuth": true,
-        "sha256": "6d7754718bd980b27469e2298655abfe3d6ad7d6bd22b765f75bbf23770ab179",
+        "sha256": "6a8a776bc67713bf394c100059ce66e718e46d6bebae0bbc63fd6b3356f461ee",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.11/expansion/linux64",
-        "version": "2.0.11"
+        "url": "https://factorio.com/get-download/2.0.12/expansion/linux64",
+        "version": "2.0.12"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.11.tar.xz",
-          "factorio_headless_x64_2.0.11.tar.xz"
+          "factorio-headless_linux_2.0.12.tar.xz",
+          "factorio_headless_x64_2.0.12.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.11.tar.xz",
+        "name": "factorio_headless_x64-2.0.12.tar.xz",
         "needsAuth": false,
-        "sha256": "7848f2d8b2b32a0efeb8a401657459486eda9b8072c221d0f9c0b450290da0d6",
+        "sha256": "d2f820e5e27a64414ed13522c4db01c82b3c6323c6380ae0aa75db4f94488d31",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.11/headless/linux64",
-        "version": "2.0.11"
+        "url": "https://factorio.com/get-download/2.0.12/headless/linux64",
+        "version": "2.0.12"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.11.tar.xz",
-          "factorio_headless_x64_2.0.11.tar.xz"
+          "factorio-headless_linux_2.0.12.tar.xz",
+          "factorio_headless_x64_2.0.12.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.11.tar.xz",
+        "name": "factorio_headless_x64-2.0.12.tar.xz",
         "needsAuth": false,
-        "sha256": "7848f2d8b2b32a0efeb8a401657459486eda9b8072c221d0f9c0b450290da0d6",
+        "sha256": "d2f820e5e27a64414ed13522c4db01c82b3c6323c6380ae0aa75db4f94488d31",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.11/headless/linux64",
-        "version": "2.0.11"
+        "url": "https://factorio.com/get-download/2.0.12/headless/linux64",
+        "version": "2.0.12"
       }
     }
   }
