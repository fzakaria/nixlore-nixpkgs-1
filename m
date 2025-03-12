From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] factorio, factorio-experimental: 2.0.32 -> 2.0.41
Date: Wed, 12 Mar 2025 21:47:54 +0000
Message-ID: <389365.patch.27008ddbb2ee@nixpkgs.nixlore.dev>
In-Reply-To: <389365@nixpkgs.nixlore.dev>
References: <389365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389365/commits/27008ddbb2eee8369187b3c101aa3867bae53ae4
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 7e1681792dd1..cc0e85adde33 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.32.tar.xz"
+          "factorio_linux_2.0.41.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.32.tar.xz",
+        "name": "factorio_alpha_x64-2.0.41.tar.xz",
         "needsAuth": true,
-        "sha256": "4c3434986bbe7d10e02b742d36ecad36f13b7c125204bf2ad34f17b804cf611f",
+        "sha256": "d6f632845056b94601f16ee6a9b818991e492a8dc687213ab49d555b7cad2069",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/alpha/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.41/alpha/linux64",
+        "version": "2.0.41"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.32.tar.xz"
+          "factorio_linux_2.0.41.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.32.tar.xz",
+        "name": "factorio_alpha_x64-2.0.41.tar.xz",
         "needsAuth": true,
-        "sha256": "4c3434986bbe7d10e02b742d36ecad36f13b7c125204bf2ad34f17b804cf611f",
+        "sha256": "d6f632845056b94601f16ee6a9b818991e492a8dc687213ab49d555b7cad2069",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/alpha/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.41/alpha/linux64",
+        "version": "2.0.41"
       }
     },
     "demo": {
@@ -50,51 +50,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.32.tar.xz"
+          "factorio-space-age_linux_2.0.41.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.32.tar.xz",
+        "name": "factorio_expansion_x64-2.0.41.tar.xz",
         "needsAuth": true,
-        "sha256": "51b1cad9d665015e200ea0f69619454ebf0f60557d1f78c857c4526dad2e3d77",
+        "sha256": "b1a085cb98b5d8800cb296578ca8f38df233b036f5c99c82e33f3eb868bb783f",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/expansion/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.41/expansion/linux64",
+        "version": "2.0.41"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.32.tar.xz"
+          "factorio-space-age_linux_2.0.41.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.32.tar.xz",
+        "name": "factorio_expansion_x64-2.0.41.tar.xz",
         "needsAuth": true,
-        "sha256": "51b1cad9d665015e200ea0f69619454ebf0f60557d1f78c857c4526dad2e3d77",
+        "sha256": "b1a085cb98b5d8800cb296578ca8f38df233b036f5c99c82e33f3eb868bb783f",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/expansion/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.41/expansion/linux64",
+        "version": "2.0.41"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.32.tar.xz",
-          "factorio_headless_x64_2.0.32.tar.xz"
+          "factorio-headless_linux_2.0.41.tar.xz",
+          "factorio_headless_x64_2.0.41.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.32.tar.xz",
+        "name": "factorio_headless_x64-2.0.41.tar.xz",
         "needsAuth": false,
-        "sha256": "2a6102ae42dcc5e8fe923bd68bcd326a569e35912acde121301e5d4d2d856417",
+        "sha256": "77ebccae8167fc1a9fc4da8c11e8410f6017b92b1a0913eb58ac5285c9eec399",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/headless/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.41/headless/linux64",
+        "version": "2.0.41"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.32.tar.xz",
-          "factorio_headless_x64_2.0.32.tar.xz"
+          "factorio-headless_linux_2.0.41.tar.xz",
+          "factorio_headless_x64_2.0.41.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.32.tar.xz",
+        "name": "factorio_headless_x64-2.0.41.tar.xz",
         "needsAuth": false,
-        "sha256": "2a6102ae42dcc5e8fe923bd68bcd326a569e35912acde121301e5d4d2d856417",
+        "sha256": "77ebccae8167fc1a9fc4da8c11e8410f6017b92b1a0913eb58ac5285c9eec399",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/headless/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.41/headless/linux64",
+        "version": "2.0.41"
       }
     }
   }
