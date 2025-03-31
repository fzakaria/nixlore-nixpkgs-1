From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] electron-chromedriver_34: 34.3.4 -> 34.4.1
Date: Mon, 31 Mar 2025 19:09:05 +0000
Message-ID: <394984.patch.3b68b1aedd5b@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/3b68b1aedd5bac138360ff7147d44dd496d67662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.4...v34.4.1
- Fixes CVE-2025-2783

(cherry picked from commit 44ad692ad9a47ad53b8b930a54550557d62a74cd)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index aa58f983b44e..e84d7eb5df49 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -56,14 +56,14 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "c1c4fdd66e0a94f5f9b09704e7c95a80f99c8c37d252bf08b2ec52150c9dc2bb",
-            "aarch64-linux": "5396d023255d3a79e807097b428c08a4325ef72be5ab5706dff66cfb996acb3c",
-            "armv7l-linux": "b39bc8cedc2283f4590db715d7a7171fb8dde9bfd1ff95cb34bfa8134a4225da",
-            "headers": "1jr209irda0d06w8jwq6lrkadkbbjdq21583s9xvcjafw26cf8dn",
-            "x86_64-darwin": "64abfaa71689a4a1d6da708935a12f44376a487a0c261b770c176cf7c96d0424",
-            "x86_64-linux": "4af0b47c198213375f822715bfcd09caba03842aba6674274f00c752a3d75a92"
+            "aarch64-darwin": "5b3ba7acb5eabf1a8651322138094ab26d313171f624456cf4b6243c74d35bc4",
+            "aarch64-linux": "1778d1c3903beaa33d75c82cb9b6769f2b303bd75c991f6e55382d916055efd4",
+            "armv7l-linux": "41b9afe8dbe5a0656d6e395ed0d00a26e5e6206a7399768066d91501f181e0d5",
+            "headers": "175n6wkz5gyj7plbjbcd6nkhbc108i2ng8ms2wvjya042mshzlqi",
+            "x86_64-darwin": "e16db516f323e30dc6fd54cac11f72bfdc8fe7852839b55a3609b30fee2318f0",
+            "x86_64-linux": "e49534cc2c68f8aa58df6f1f2c1706b579b54f9ae362dba6a04469c04f1da9f3"
         },
-        "version": "34.3.4"
+        "version": "34.4.1"
     },
     "35": {
         "hashes": {
