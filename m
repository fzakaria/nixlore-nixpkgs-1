From: "Chandler Swift" <chandler@chandlerswift.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio, factorio-experimental: update to 2.0.42
Date: Sat, 22 Mar 2025 00:48:55 +0000
Message-ID: <391988.patch.8e0a27820a87@nixpkgs.nixlore.dev>
In-Reply-To: <391988@nixpkgs.nixlore.dev>
References: <391988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391988/commits/8e0a27820a87dd67d433f223373b7d8a0be0277d
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 84 +++++++++++++-------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index c28ecb7d03d3..d8bb05ec8e23 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,99 +3,99 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.41.tar.xz"
+          "factorio_linux_2.0.42.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.41.tar.xz",
+        "name": "factorio_alpha_x64-2.0.42.tar.xz",
         "needsAuth": true,
-        "sha256": "d6f632845056b94601f16ee6a9b818991e492a8dc687213ab49d555b7cad2069",
+        "sha256": "c99a4349d4e29e0fd16ecbd710958232d454d3a412ec23b4ff2bd93a31e306ff",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.41/alpha/linux64",
-        "version": "2.0.41"
+        "url": "https://factorio.com/get-download/2.0.42/alpha/linux64",
+        "version": "2.0.42"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.41.tar.xz"
+          "factorio_linux_2.0.42.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.41.tar.xz",
+        "name": "factorio_alpha_x64-2.0.42.tar.xz",
         "needsAuth": true,
-        "sha256": "d6f632845056b94601f16ee6a9b818991e492a8dc687213ab49d555b7cad2069",
+        "sha256": "c99a4349d4e29e0fd16ecbd710958232d454d3a412ec23b4ff2bd93a31e306ff",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.41/alpha/linux64",
-        "version": "2.0.41"
+        "url": "https://factorio.com/get-download/2.0.42/alpha/linux64",
+        "version": "2.0.42"
       }
     },
     "demo": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-demo_linux_2.0.40.tar.xz"
+          "factorio-demo_linux_2.0.42.tar.xz"
         ],
-        "name": "factorio_demo_x64-2.0.40.tar.xz",
+        "name": "factorio_demo_x64-2.0.42.tar.xz",
         "needsAuth": false,
-        "sha256": "91ab921f8599c575f6090f5539090fb2eb42eb0d8bc83f366da078d995c639e6",
+        "sha256": "eb06c7521f7ed557e6642a7954b0395ee5c993367e1f97c65f0336a94abbba42",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.40/demo/linux64",
-        "version": "2.0.40"
+        "url": "https://factorio.com/get-download/2.0.42/demo/linux64",
+        "version": "2.0.42"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-demo_linux_2.0.27.tar.xz"
+          "factorio-demo_linux_2.0.42.tar.xz"
         ],
-        "name": "factorio_demo_x64-2.0.27.tar.xz",
+        "name": "factorio_demo_x64-2.0.42.tar.xz",
         "needsAuth": false,
-        "sha256": "75938e76d0e730273616e2441ae3c3bc238bb3cfa38d34a43e5fb25a3d1f2323",
+        "sha256": "eb06c7521f7ed557e6642a7954b0395ee5c993367e1f97c65f0336a94abbba42",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.27/demo/linux64",
-        "version": "2.0.27"
+        "url": "https://factorio.com/get-download/2.0.42/demo/linux64",
+        "version": "2.0.42"
       }
     },
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.41.tar.xz"
+          "factorio-space-age_linux_2.0.42.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.41.tar.xz",
+        "name": "factorio_expansion_x64-2.0.42.tar.xz",
         "needsAuth": true,
-        "sha256": "b1a085cb98b5d8800cb296578ca8f38df233b036f5c99c82e33f3eb868bb783f",
+        "sha256": "41c8c8dacad22f5d94399cd5272a3311e38917937bd1a4d102aac7286afc580e",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.41/expansion/linux64",
-        "version": "2.0.41"
+        "url": "https://factorio.com/get-download/2.0.42/expansion/linux64",
+        "version": "2.0.42"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.41.tar.xz"
+          "factorio-space-age_linux_2.0.42.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.41.tar.xz",
+        "name": "factorio_expansion_x64-2.0.42.tar.xz",
         "needsAuth": true,
-        "sha256": "b1a085cb98b5d8800cb296578ca8f38df233b036f5c99c82e33f3eb868bb783f",
+        "sha256": "41c8c8dacad22f5d94399cd5272a3311e38917937bd1a4d102aac7286afc580e",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.41/expansion/linux64",
-        "version": "2.0.41"
+        "url": "https://factorio.com/get-download/2.0.42/expansion/linux64",
+        "version": "2.0.42"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.41.tar.xz",
-          "factorio_headless_x64_2.0.41.tar.xz"
+          "factorio-headless_linux_2.0.42.tar.xz",
+          "factorio_headless_x64_2.0.42.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.41.tar.xz",
+        "name": "factorio_headless_x64-2.0.42.tar.xz",
         "needsAuth": false,
-        "sha256": "77ebccae8167fc1a9fc4da8c11e8410f6017b92b1a0913eb58ac5285c9eec399",
+        "sha256": "b5b8b8bdc915e67dbc1710cd3d6aa6802d397b7c0f47db07da8acf39d5bd6376",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.41/headless/linux64",
-        "version": "2.0.41"
+        "url": "https://factorio.com/get-download/2.0.42/headless/linux64",
+        "version": "2.0.42"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.41.tar.xz",
-          "factorio_headless_x64_2.0.41.tar.xz"
+          "factorio-headless_linux_2.0.42.tar.xz",
+          "factorio_headless_x64_2.0.42.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.41.tar.xz",
+        "name": "factorio_headless_x64-2.0.42.tar.xz",
         "needsAuth": false,
-        "sha256": "77ebccae8167fc1a9fc4da8c11e8410f6017b92b1a0913eb58ac5285c9eec399",
+        "sha256": "b5b8b8bdc915e67dbc1710cd3d6aa6802d397b7c0f47db07da8acf39d5bd6376",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.41/headless/linux64",
-        "version": "2.0.41"
+        "url": "https://factorio.com/get-download/2.0.42/headless/linux64",
+        "version": "2.0.42"
       }
     }
   }
