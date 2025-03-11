From: "itslychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.0.32 -> 2.0.39
Date: Tue, 11 Mar 2025 13:35:44 +0000
Message-ID: <388977.patch.ed678abb75d4@nixpkgs.nixlore.dev>
In-Reply-To: <388977@nixpkgs.nixlore.dev>
References: <388977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388977/commits/ed678abb75d41c6fbdd96e2d8d9fc5aa406147a3
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 73 +++++++++++++-------------
 1 file changed, 36 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 7e1681792dd1..376558ed893b 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.32.tar.xz"
+          "factorio_linux_2.0.39.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.32.tar.xz",
+        "name": "factorio_alpha_x64-2.0.39.tar.xz",
         "needsAuth": true,
-        "sha256": "4c3434986bbe7d10e02b742d36ecad36f13b7c125204bf2ad34f17b804cf611f",
+        "sha256": "0106e12a8f45bd0dc33558456bd9c1955f9b423a59d61cf2185f2c18835a5a51",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/alpha/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.39/alpha/linux64",
+        "version": "2.0.39"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.32.tar.xz"
+          "factorio_linux_2.0.39.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.32.tar.xz",
+        "name": "factorio_alpha_x64-2.0.39.tar.xz",
         "needsAuth": true,
-        "sha256": "4c3434986bbe7d10e02b742d36ecad36f13b7c125204bf2ad34f17b804cf611f",
+        "sha256": "0106e12a8f45bd0dc33558456bd9c1955f9b423a59d61cf2185f2c18835a5a51",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/alpha/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.39/alpha/linux64",
+        "version": "2.0.39"
       }
     },
     "demo": {
@@ -37,64 +37,63 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_demo_x64_1.1.110.tar.xz"
+          "factorio_demo_x64_2.0.27.tar.xz"
         ],
-        "name": "factorio_demo_x64-1.1.110.tar.xz",
+        "name": "factorio_demo_x64-2.0.27.tar.xz",
         "needsAuth": false,
-        "sha256": "bddb91dcba9f300c25d590f861772eaf41f0b6ce8ae6b754de00d0e5f3eb5a35",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.110/demo/linux64",
-        "version": "1.1.110"
+        "url": "https://factorio.com/get-download/2.0.27/demo/linux64",
+        "version": "2.0.27"
       }
     },
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.32.tar.xz"
+          "factorio-space-age_linux_2.0.39.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.32.tar.xz",
+        "name": "factorio_expansion_x64-2.0.39.tar.xz",
         "needsAuth": true,
-        "sha256": "51b1cad9d665015e200ea0f69619454ebf0f60557d1f78c857c4526dad2e3d77",
+        "sha256": "9323b622478238a78129a99fe9d0d9c8f19ccc0361d95005d6ae45a838acf155",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/expansion/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.39/expansion/linux64",
+        "version": "2.0.39"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.32.tar.xz"
+          "factorio-space-age_linux_2.0.39.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.32.tar.xz",
+        "name": "factorio_expansion_x64-2.0.39.tar.xz",
         "needsAuth": true,
-        "sha256": "51b1cad9d665015e200ea0f69619454ebf0f60557d1f78c857c4526dad2e3d77",
+        "sha256": "9323b622478238a78129a99fe9d0d9c8f19ccc0361d95005d6ae45a838acf155",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/expansion/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.39/expansion/linux64",
+        "version": "2.0.39"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.32.tar.xz",
-          "factorio_headless_x64_2.0.32.tar.xz"
+          "factorio-headless_linux_2.0.39.tar.xz",
+          "factorio_headless_x64_2.0.39.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.32.tar.xz",
+        "name": "factorio_headless_x64-2.0.39.tar.xz",
         "needsAuth": false,
-        "sha256": "2a6102ae42dcc5e8fe923bd68bcd326a569e35912acde121301e5d4d2d856417",
+        "sha256": "0f8a3d0e43797b5ff4d8b85d7c334b095a3f07d9aa7f80b1e87f94939a93df34",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/headless/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.39/headless/linux64",
+        "version": "2.0.39"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.32.tar.xz",
-          "factorio_headless_x64_2.0.32.tar.xz"
+          "factorio-headless_linux_2.0.39.tar.xz",
+          "factorio_headless_x64_2.0.39.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.32.tar.xz",
+        "name": "factorio_headless_x64-2.0.39.tar.xz",
         "needsAuth": false,
-        "sha256": "2a6102ae42dcc5e8fe923bd68bcd326a569e35912acde121301e5d4d2d856417",
+        "sha256": "0f8a3d0e43797b5ff4d8b85d7c334b095a3f07d9aa7f80b1e87f94939a93df34",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.32/headless/linux64",
-        "version": "2.0.32"
+        "url": "https://factorio.com/get-download/2.0.39/headless/linux64",
+        "version": "2.0.39"
       }
     }
   }
