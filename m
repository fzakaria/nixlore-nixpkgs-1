From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] electron-chromedriver_34: 34.3.0 -> 34.3.1
Date: Thu, 20 Mar 2025 00:08:07 +0000
Message-ID: <391408.patch.9a7d2be5363c@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/9a7d2be5363c60a3c13cf52d4dd7a28d0d2232c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.3.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.0...v34.3.1

(cherry picked from commit 50125f1cf438319423125195fb116cc8d261fc9c)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 879cf880fe0e..3b6e32ea3e5a 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -56,13 +56,13 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "93a24cd159dcf9ad0015c4837cd20d6b85650b03373eff54c0e170c174d46812",
-            "aarch64-linux": "c635c23d92ecea82a914717cd398a15bc5f805c9d06c83ed8d3553d5aaf35f58",
-            "armv7l-linux": "c8833cdbc63f3b6df18b85ae1619e44a23d105a849d5249a2b27a0ed0b445b6b",
-            "headers": "1fgagzl5568pnk1h4sil6k8i1ghdmfdhjazg5v6prsky0q8xa325",
-            "x86_64-darwin": "f9156cb6ec55f364677134896391a6e98878299e6c78545876b3edce3103d88c",
-            "x86_64-linux": "f7d7220f5c9941cdec532f99e4f1b2caaf43b294a054bfe284caa5b8a50120d0"
+            "aarch64-darwin": "78c620463e1e0fb459339afbcb8f11dcb93cb0b34c3140dd8207a8c3cefc18ba",
+            "aarch64-linux": "8061bf64c59499c0c48c373a1cdb85e42131bde1937e7bde9589739019f1c177",
+            "armv7l-linux": "5a4532e959abd0c2d14db22b3d47c34f5a7d6f354fdf4b91df25d9d877d9be16",
+            "headers": "0jhxh21hpz4g0mkfsxx9fr9qmc5nwaqrw1afqh76fnhdsz12fxsj",
+            "x86_64-darwin": "0c7a0f4f9216737847c71e02c6bf32d1cbe23a7b8c4eaed72d377709e5105691",
+            "x86_64-linux": "905f8e56da9586a76084368b61cc1eef45526034ffa2e5400a05355b4b7d631f"
         },
-        "version": "34.3.0"
+        "version": "34.3.1"
     }
 }
