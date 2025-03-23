From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] electron_33-bin: 33.4.6 -> 33.4.8
Date: Sun, 23 Mar 2025 17:53:15 +0000
Message-ID: <392461.patch.f95b89b98724@nixpkgs.nixlore.dev>
In-Reply-To: <392461@nixpkgs.nixlore.dev>
References: <392461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392461/commits/f95b89b987240e56aa5924e3ea3fe8841b5295e3
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.8
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.6...v33.4.8
- Fixes CVE-2025-2783
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index f371d98ae644..fa5e573bc5f2 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -12,14 +12,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "a7616e1fec12241cde5c130e8e05650d702fa6c6b9c2b3a09790e8adaf4bdb82",
-            "aarch64-linux": "b5754231a5d946526b31f97add5d6c6c6a4e77ea5f25c9b10e02b9b4f03ad926",
-            "armv7l-linux": "5b111adf94d6c7be2983b6704285f298133de2ef770590538bdcc17f55849c73",
-            "headers": "0w86j77zm2fahd6a6p7kwwk6nw07cis7c5zchawpgxhnpc8x8ajb",
-            "x86_64-darwin": "38ec29d9bf6f1f73703a6fd68791f62b8eb84faf7497c741c7fbf7ee8cd9faae",
-            "x86_64-linux": "87082e3dc30598c8e484a1a529736c54e3f7844e8023d3ef7f81924e78b255e8"
+            "aarch64-darwin": "b1425938a053b47bdf1c3c28abd146defb7372a8e645adb0a2f2a9650ca6a36d",
+            "aarch64-linux": "0f7350d2aa0d03b4e57aced4cc921a71fa15a0a5528ee463651771cb415e0381",
+            "armv7l-linux": "153938fe15bf90e2ff6429d1f7db19144b01b8ec12a00a351fdb9fee56c585c3",
+            "headers": "1ji9mxjh2pigx1ldvp6m9ydlkcyvl6mrrpqsbvzvxd2spppzih0d",
+            "x86_64-darwin": "38d247a3540650e21ee8d99a8e07b3c9f40439ad09cc176628adb2af948070f6",
+            "x86_64-linux": "ae5cb348d7697f4acfb6d19dddc4ffc9fae1a687be5bee66684279a82fd8621b"
         },
-        "version": "33.4.6"
+        "version": "33.4.8"
     },
     "34": {
         "hashes": {
