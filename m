From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] factorio, factorio-experimental: 2.0.28 -> 2.0.32
Date: Sun, 16 Mar 2025 14:02:43 +0000
Message-ID: <390392.patch.84f6d37838ba@nixpkgs.nixlore.dev>
In-Reply-To: <390392@nixpkgs.nixlore.dev>
References: <390392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390392/commits/84f6d37838ba29cb5606192b843e7051b6f4ee7f
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab224822391f803e3b58c65f753162361e769075)
---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index a276ded9f049..7e1681792dd1 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.28.tar.xz"
+          "factorio_linux_2.0.32.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.28.tar.xz",
+        "name": "factorio_alpha_x64-2.0.32.tar.xz",
         "needsAuth": true,
-        "sha256": "d3acf17e4ca56e3332e920a015d5ca53aea73088460c8b2f67e04b04e7b912bb",
+        "sha256": "4c3434986bbe7d10e02b742d36ecad36f13b7c125204bf2ad34f17b804cf611f",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.28/alpha/linux64",
-        "version": "2.0.28"
+        "url": "https://factorio.com/get-download/2.0.32/alpha/linux64",
+        "version": "2.0.32"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.28.tar.xz"
+          "factorio_linux_2.0.32.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.28.tar.xz",
+        "name": "factorio_alpha_x64-2.0.32.tar.xz",
         "needsAuth": true,
-        "sha256": "d3acf17e4ca56e3332e920a015d5ca53aea73088460c8b2f67e04b04e7b912bb",
+        "sha256": "4c3434986bbe7d10e02b742d36ecad36f13b7c125204bf2ad34f17b804cf611f",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.28/alpha/linux64",
-        "version": "2.0.28"
+        "url": "https://factorio.com/get-download/2.0.32/alpha/linux64",
+        "version": "2.0.32"
       }
     },
     "demo": {
@@ -50,51 +50,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.28.tar.xz"
+          "factorio-space-age_linux_2.0.32.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.28.tar.xz",
+        "name": "factorio_expansion_x64-2.0.32.tar.xz",
         "needsAuth": true,
-        "sha256": "e3eee33c439abaffa305dd5c86edea97fbaa2a2b34c368cae3595c1d5d22739e",
+        "sha256": "51b1cad9d665015e200ea0f69619454ebf0f60557d1f78c857c4526dad2e3d77",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.28/expansion/linux64",
-        "version": "2.0.28"
+        "url": "https://factorio.com/get-download/2.0.32/expansion/linux64",
+        "version": "2.0.32"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.28.tar.xz"
+          "factorio-space-age_linux_2.0.32.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.28.tar.xz",
+        "name": "factorio_expansion_x64-2.0.32.tar.xz",
         "needsAuth": true,
-        "sha256": "e3eee33c439abaffa305dd5c86edea97fbaa2a2b34c368cae3595c1d5d22739e",
+        "sha256": "51b1cad9d665015e200ea0f69619454ebf0f60557d1f78c857c4526dad2e3d77",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.28/expansion/linux64",
-        "version": "2.0.28"
+        "url": "https://factorio.com/get-download/2.0.32/expansion/linux64",
+        "version": "2.0.32"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.28.tar.xz",
-          "factorio_headless_x64_2.0.28.tar.xz"
+          "factorio-headless_linux_2.0.32.tar.xz",
+          "factorio_headless_x64_2.0.32.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.28.tar.xz",
+        "name": "factorio_headless_x64-2.0.32.tar.xz",
         "needsAuth": false,
-        "sha256": "ea9937b6adc7a18e17a4e1e64992ec389407497b36e68280bb14fcdd4c884dd3",
+        "sha256": "2a6102ae42dcc5e8fe923bd68bcd326a569e35912acde121301e5d4d2d856417",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.28/headless/linux64",
-        "version": "2.0.28"
+        "url": "https://factorio.com/get-download/2.0.32/headless/linux64",
+        "version": "2.0.32"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.28.tar.xz",
-          "factorio_headless_x64_2.0.28.tar.xz"
+          "factorio-headless_linux_2.0.32.tar.xz",
+          "factorio_headless_x64_2.0.32.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.28.tar.xz",
+        "name": "factorio_headless_x64-2.0.32.tar.xz",
         "needsAuth": false,
-        "sha256": "ea9937b6adc7a18e17a4e1e64992ec389407497b36e68280bb14fcdd4c884dd3",
+        "sha256": "2a6102ae42dcc5e8fe923bd68bcd326a569e35912acde121301e5d4d2d856417",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.28/headless/linux64",
-        "version": "2.0.28"
+        "url": "https://factorio.com/get-download/2.0.32/headless/linux64",
+        "version": "2.0.32"
       }
     }
   }
