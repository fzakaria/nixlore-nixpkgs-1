From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] electron_34-bin: 34.3.0 -> 34.3.1
Date: Thu, 20 Mar 2025 00:08:06 +0000
Message-ID: <391408.patch.18e46340cb9a@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/18e46340cb9a0f3cb74642c8929aeed0496b88dd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.3.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.0...v34.3.1

(cherry picked from commit dc2ed10ee49ac386df8ed6447ab4c5a68b304d31)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index f3353355e9bb..d23662fe5f9f 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -89,13 +89,13 @@
     },
     "34": {
         "hashes": {
-            "aarch64-darwin": "a55e2923651791d8517241f7334f336a7b3a736c35643fccbd32b7ba2e37ca1d",
-            "aarch64-linux": "06895af4db0762a2c33f065bd71b92ebec5c9c557ffb2e3402aac74880687310",
-            "armv7l-linux": "e7c7d9dc69f882c095d560cc20743790d15dbfd868fdfc91f81deeeae6fff90a",
-            "headers": "1fgagzl5568pnk1h4sil6k8i1ghdmfdhjazg5v6prsky0q8xa325",
-            "x86_64-darwin": "67a85561dee115195dc161ea512b93b7f524891eee5f271b8f93d63f8146bfc4",
-            "x86_64-linux": "263ce56f37b6ab7954d1644bebd429c4c1522ddc48b55e8b3cbc4098def62588"
+            "aarch64-darwin": "bde854ae98f40e512c34e15cd76e21f65ba030e507166dabeaaaaa614407980e",
+            "aarch64-linux": "d040363fa746cabdd2b63b586bfff7602a4d4e98eff9bab36e62caf733e2f2a2",
+            "armv7l-linux": "b71087c3485d42c45adc30e568eefa09aa0cd2781bf681fa62d3a544b1be9f02",
+            "headers": "0jhxh21hpz4g0mkfsxx9fr9qmc5nwaqrw1afqh76fnhdsz12fxsj",
+            "x86_64-darwin": "ec00ddc079f54f2bdd991935b34f7d0601816b902edb24caa4abebb3392e4033",
+            "x86_64-linux": "42629b67a5a119d6e352ad6aabdf16c212a7010ff905e050d34741178f435c73"
         },
-        "version": "34.3.0"
+        "version": "34.3.1"
     }
 }
