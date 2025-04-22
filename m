From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] electron_33-bin: 33.4.8 -> 33.4.9
Date: Tue, 22 Apr 2025 13:06:21 +0000
Message-ID: <400842.patch.435f7506ebfd@nixpkgs.nixlore.dev>
In-Reply-To: <400842@nixpkgs.nixlore.dev>
References: <400842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400842/commits/435f7506ebfdb4836312b9850783d7a9c7ca47a8
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.8...v33.4.9

(cherry picked from commit 5b3e3e19f0b38019d76b6e0e4ec2012fe1d8cb4d)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 42c0426f1b0a..809214c58975 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -78,14 +78,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "b1425938a053b47bdf1c3c28abd146defb7372a8e645adb0a2f2a9650ca6a36d",
-            "aarch64-linux": "0f7350d2aa0d03b4e57aced4cc921a71fa15a0a5528ee463651771cb415e0381",
-            "armv7l-linux": "153938fe15bf90e2ff6429d1f7db19144b01b8ec12a00a351fdb9fee56c585c3",
-            "headers": "1ji9mxjh2pigx1ldvp6m9ydlkcyvl6mrrpqsbvzvxd2spppzih0d",
-            "x86_64-darwin": "38d247a3540650e21ee8d99a8e07b3c9f40439ad09cc176628adb2af948070f6",
-            "x86_64-linux": "ae5cb348d7697f4acfb6d19dddc4ffc9fae1a687be5bee66684279a82fd8621b"
+            "aarch64-darwin": "daef5f578fdd274d4a5d662c5ed599e835a35c02ebeeb02df6a81c5488b97b2b",
+            "aarch64-linux": "405f01c3eb4bb054e611c9268e61bfbb46ac3b80f88786d7667a6710029cdb42",
+            "armv7l-linux": "b77649009ec91f4e7281cd4e99d8359da477f491b4f770087be665e6313690a7",
+            "headers": "0gwin292x5ryx41kw0c801b4ipin9q1agnigdv31vcd4y0na2p3s",
+            "x86_64-darwin": "a36a81878c05b10d415323077320e0be0d99581728e565e30cf29aa228ca2dc0",
+            "x86_64-linux": "bdb3ef8f1700ed8a770b108d12a755038e49c6040c62d5396271ca7ccb30e6e5"
         },
-        "version": "33.4.8"
+        "version": "33.4.9"
     },
     "34": {
         "hashes": {
