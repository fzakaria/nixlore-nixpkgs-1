From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.0.14 -> 2.0.15
Date: Wed, 06 Nov 2024 15:46:36 +0000
Message-ID: <354040.patch.16518a3f3d4b@nixpkgs.nixlore.dev>
In-Reply-To: <354040@nixpkgs.nixlore.dev>
References: <354040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354040/commits/16518a3f3d4be90eb8ca7f961b12349ccce9c0b5
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 539f31d6f00d..2cc76cc16697 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.14.tar.xz"
+          "factorio_linux_2.0.16.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.14.tar.xz",
+        "name": "factorio_alpha_x64-2.0.16.tar.xz",
         "needsAuth": true,
-        "sha256": "8853ce1cdea0c142f78c3ebb3b7d51420f9eb28e9113f2be08a12d4e476dcadc",
+        "sha256": "9828ae257a3b2f95de2dae2f262e9d8d6b85f356911449166ceef1472d231e6d",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.14/alpha/linux64",
-        "version": "2.0.14"
+        "url": "https://factorio.com/get-download/2.0.16/alpha/linux64",
+        "version": "2.0.16"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.14.tar.xz"
+          "factorio_linux_2.0.15.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.14.tar.xz",
+        "name": "factorio_alpha_x64-2.0.15.tar.xz",
         "needsAuth": true,
-        "sha256": "8853ce1cdea0c142f78c3ebb3b7d51420f9eb28e9113f2be08a12d4e476dcadc",
+        "sha256": "39df353fe8f14394d2618b9627659f3c0c16922362708e681f006083a8f5163e",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.14/alpha/linux64",
-        "version": "2.0.14"
+        "url": "https://factorio.com/get-download/2.0.15/alpha/linux64",
+        "version": "2.0.15"
       }
     },
     "demo": {
@@ -51,51 +51,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.14.tar.xz"
+          "factorio-space-age_linux_2.0.16.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.14.tar.xz",
+        "name": "factorio_expansion_x64-2.0.16.tar.xz",
         "needsAuth": true,
-        "sha256": "7878444d65dc12815d7ce4d2c941441b8b7e05605e3f0bd69d45d02b3aa8f81a",
+        "sha256": "32ae1b8f525148b3bb1f68e41b398543c2b0da29734f9f3b4f9509a86c64ecf4",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.14/expansion/linux64",
-        "version": "2.0.14"
+        "url": "https://factorio.com/get-download/2.0.16/expansion/linux64",
+        "version": "2.0.16"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.14.tar.xz"
+          "factorio-space-age_linux_2.0.15.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.14.tar.xz",
+        "name": "factorio_expansion_x64-2.0.15.tar.xz",
         "needsAuth": true,
-        "sha256": "7878444d65dc12815d7ce4d2c941441b8b7e05605e3f0bd69d45d02b3aa8f81a",
+        "sha256": "09de33402fee3dbae9d0207409f05a19e2fa8019b53d3de96557d2ec904e10f3",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.14/expansion/linux64",
-        "version": "2.0.14"
+        "url": "https://factorio.com/get-download/2.0.15/expansion/linux64",
+        "version": "2.0.15"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.14.tar.xz",
-          "factorio_headless_x64_2.0.14.tar.xz"
+          "factorio-headless_linux_2.0.16.tar.xz",
+          "factorio_headless_x64_2.0.16.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.14.tar.xz",
+        "name": "factorio_headless_x64-2.0.16.tar.xz",
         "needsAuth": false,
-        "sha256": "5a4bc4c3b2a97ed1fc58eb796321e848dcc64435bd91013dd9c78a14a8ce8815",
+        "sha256": "f2069b4b746500d945eeb67ef7eda5e7aebe7fd0294c2af4e117af22a3bbaea3",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.14/headless/linux64",
-        "version": "2.0.14"
+        "url": "https://factorio.com/get-download/2.0.16/headless/linux64",
+        "version": "2.0.16"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.14.tar.xz",
-          "factorio_headless_x64_2.0.14.tar.xz"
+          "factorio-headless_linux_2.0.15.tar.xz",
+          "factorio_headless_x64_2.0.15.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.14.tar.xz",
+        "name": "factorio_headless_x64-2.0.15.tar.xz",
         "needsAuth": false,
-        "sha256": "5a4bc4c3b2a97ed1fc58eb796321e848dcc64435bd91013dd9c78a14a8ce8815",
+        "sha256": "70b441cb807811a60586c01107248c1d8d7ae043bd1f23675fc924fbaaa538d8",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.14/headless/linux64",
-        "version": "2.0.14"
+        "url": "https://factorio.com/get-download/2.0.15/headless/linux64",
+        "version": "2.0.15"
       }
     }
   }
