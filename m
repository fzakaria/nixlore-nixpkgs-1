From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] electron-chromedriver_34: 34.3.3 -> 34.3.4
Date: Mon, 31 Mar 2025 19:08:59 +0000
Message-ID: <394984.patch.f4ba57b39729@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/f4ba57b39729fd4852dae73209276064d370aa36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.3.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.3...v34.3.4
- Fixes CVE-2025-1920

(cherry picked from commit eb059ed15933561d08ce9856fa3c85e2e3fa59bf)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index a1ae776bb1d0..8edf2638fded 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -56,14 +56,14 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "aa80917205c7bf0c3fa01c4c9246415d1668836ba8244509e495d67fa197f383",
-            "aarch64-linux": "6c99a95b2c9fc98636678c44477f11c39e2603d93211f41e788442445a210020",
-            "armv7l-linux": "b1c0ebc724e8e833201b23348477f348086cfd102879d6c1cc8269f72e177d72",
-            "headers": "0a41rnr2fbhrqgxzhglvm3xxznhh01zhl92qmdz2r9kj352lm4bl",
-            "x86_64-darwin": "7ba6b42a5fba86391c3f496db885fd240b22e8fa80790747a11697dab80ef099",
-            "x86_64-linux": "999fb44c5877b34da0ee6e24eb0ce74e521ed47e84db107b6037488ec51d45f1"
+            "aarch64-darwin": "c1c4fdd66e0a94f5f9b09704e7c95a80f99c8c37d252bf08b2ec52150c9dc2bb",
+            "aarch64-linux": "5396d023255d3a79e807097b428c08a4325ef72be5ab5706dff66cfb996acb3c",
+            "armv7l-linux": "b39bc8cedc2283f4590db715d7a7171fb8dde9bfd1ff95cb34bfa8134a4225da",
+            "headers": "1jr209irda0d06w8jwq6lrkadkbbjdq21583s9xvcjafw26cf8dn",
+            "x86_64-darwin": "64abfaa71689a4a1d6da708935a12f44376a487a0c261b770c176cf7c96d0424",
+            "x86_64-linux": "4af0b47c198213375f822715bfcd09caba03842aba6674274f00c752a3d75a92"
         },
-        "version": "34.3.3"
+        "version": "34.3.4"
     },
     "35": {
         "hashes": {
