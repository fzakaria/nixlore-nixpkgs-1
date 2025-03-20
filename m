From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] electron-chromedriver_34: 34.3.1 -> 34.3.2
Date: Thu, 20 Mar 2025 00:08:10 +0000
Message-ID: <391408.patch.be8dfc08b47a@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/be8dfc08b47afebd58364b71db931aa6bd5a4347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.3.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.1...v34.3.2

(cherry picked from commit 178d473dcbf86c8faf9f33c608199da76ea01dfb)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 3b6e32ea3e5a..176b6c14b1b2 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -56,13 +56,13 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "78c620463e1e0fb459339afbcb8f11dcb93cb0b34c3140dd8207a8c3cefc18ba",
-            "aarch64-linux": "8061bf64c59499c0c48c373a1cdb85e42131bde1937e7bde9589739019f1c177",
-            "armv7l-linux": "5a4532e959abd0c2d14db22b3d47c34f5a7d6f354fdf4b91df25d9d877d9be16",
-            "headers": "0jhxh21hpz4g0mkfsxx9fr9qmc5nwaqrw1afqh76fnhdsz12fxsj",
-            "x86_64-darwin": "0c7a0f4f9216737847c71e02c6bf32d1cbe23a7b8c4eaed72d377709e5105691",
-            "x86_64-linux": "905f8e56da9586a76084368b61cc1eef45526034ffa2e5400a05355b4b7d631f"
+            "aarch64-darwin": "c9b82c9f381742e839fea00aeb14f24519bcaf38a0f4eed25532191701f9535b",
+            "aarch64-linux": "1cabad4f3303ac2ff172a9f22185f64944dbaa6fc68271609077158eaefdee35",
+            "armv7l-linux": "4213ce52c72ef414179b5c5c22ae8423847ff030d438296bd6c2aac763930a7b",
+            "headers": "0qzvyqr3jy5bkfv9rwngqjad0gbq1f399d077y4vad5i0mrpqn61",
+            "x86_64-darwin": "d556c1e2b06f1bf131e83c2fb981de755c28e1083a884d257eb964815be16b0c",
+            "x86_64-linux": "3c64c08221fdfc0f4be60ea8b1b126f2ecca45f60001b63778522f711022c6ea"
         },
-        "version": "34.3.1"
+        "version": "34.3.2"
     }
 }
