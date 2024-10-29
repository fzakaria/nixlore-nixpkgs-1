From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] factorio: 2.0.12 -> 2.0.13
Date: Tue, 29 Oct 2024 16:11:46 +0000
Message-ID: <352137.patch.fedfbdbd19e9@nixpkgs.nixlore.dev>
In-Reply-To: <352137@nixpkgs.nixlore.dev>
References: <352137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352137/commits/fedfbdbd19e9c74b54dcc2bdf5480a05a08713dc
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 64 +++++++++++++-------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 515cd3d66f00..989b3bea7fd7 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,25 +3,25 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.12.tar.xz"
+          "factorio_linux_2.0.13.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.12.tar.xz",
+        "name": "factorio_alpha_x64-2.0.13.tar.xz",
         "needsAuth": true,
-        "sha256": "e7307263990274f673e45df9d839c7754a49e389e80a01a79217dfec5532b104",
+        "sha256": "25fc4c8b0c0b63d8024e1e76efda50e6f8348e967e03c2770eb8a867494b9c98",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.12/alpha/linux64",
-        "version": "2.0.12"
+        "url": "https://factorio.com/get-download/2.0.13/alpha/linux64",
+        "version": "2.0.13"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.12.tar.xz"
+          "factorio_linux_2.0.13.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.12.tar.xz",
+        "name": "factorio_alpha_x64-2.0.13.tar.xz",
         "needsAuth": true,
-        "sha256": "e7307263990274f673e45df9d839c7754a49e389e80a01a79217dfec5532b104",
+        "sha256": "25fc4c8b0c0b63d8024e1e76efda50e6f8348e967e03c2770eb8a867494b9c98",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.12/alpha/linux64",
-        "version": "2.0.12"
+        "url": "https://factorio.com/get-download/2.0.13/alpha/linux64",
+        "version": "2.0.13"
       }
     },
     "demo": {
@@ -51,51 +51,51 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.12.tar.xz"
+          "factorio-space-age_linux_2.0.13.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.12.tar.xz",
+        "name": "factorio_expansion_x64-2.0.13.tar.xz",
         "needsAuth": true,
-        "sha256": "6a8a776bc67713bf394c100059ce66e718e46d6bebae0bbc63fd6b3356f461ee",
+        "sha256": "5834dc11791aa24c0edc6ecfdd223f80af9c6842c39be0fb8c3b188463ec0f54",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.12/expansion/linux64",
-        "version": "2.0.12"
+        "url": "https://factorio.com/get-download/2.0.13/expansion/linux64",
+        "version": "2.0.13"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.12.tar.xz"
+          "factorio-space-age_linux_2.0.13.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.12.tar.xz",
+        "name": "factorio_expansion_x64-2.0.13.tar.xz",
         "needsAuth": true,
-        "sha256": "6a8a776bc67713bf394c100059ce66e718e46d6bebae0bbc63fd6b3356f461ee",
+        "sha256": "5834dc11791aa24c0edc6ecfdd223f80af9c6842c39be0fb8c3b188463ec0f54",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.12/expansion/linux64",
-        "version": "2.0.12"
+        "url": "https://factorio.com/get-download/2.0.13/expansion/linux64",
+        "version": "2.0.13"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.12.tar.xz",
-          "factorio_headless_x64_2.0.12.tar.xz"
+          "factorio-headless_linux_2.0.13.tar.xz",
+          "factorio_headless_x64_2.0.13.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.12.tar.xz",
+        "name": "factorio_headless_x64-2.0.13.tar.xz",
         "needsAuth": false,
-        "sha256": "d2f820e5e27a64414ed13522c4db01c82b3c6323c6380ae0aa75db4f94488d31",
+        "sha256": "27b36901a39e593adf28418c0286142c6c7a9f83d156963c7369bd405a25c7d1",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.12/headless/linux64",
-        "version": "2.0.12"
+        "url": "https://factorio.com/get-download/2.0.13/headless/linux64",
+        "version": "2.0.13"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.12.tar.xz",
-          "factorio_headless_x64_2.0.12.tar.xz"
+          "factorio-headless_linux_2.0.13.tar.xz",
+          "factorio_headless_x64_2.0.13.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.12.tar.xz",
+        "name": "factorio_headless_x64-2.0.13.tar.xz",
         "needsAuth": false,
-        "sha256": "d2f820e5e27a64414ed13522c4db01c82b3c6323c6380ae0aa75db4f94488d31",
+        "sha256": "27b36901a39e593adf28418c0286142c6c7a9f83d156963c7369bd405a25c7d1",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.12/headless/linux64",
-        "version": "2.0.12"
+        "url": "https://factorio.com/get-download/2.0.13/headless/linux64",
+        "version": "2.0.13"
       }
     }
   }
