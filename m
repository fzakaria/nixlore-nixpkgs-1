From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] electron_33-bin: 33.4.5 -> 33.4.6
Date: Mon, 31 Mar 2025 19:08:56 +0000
Message-ID: <394984.patch.ad4a758dc509@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/ad4a758dc50958881ed072119b39afedbdee1eee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.5...v33.4.6
- Fixes CVE-2025-1920

(cherry picked from commit 7c9a73fc2393ff3d6d1450972dcdcbf5df2612e3)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index af9eb9b91e9b..0d67e0e62aaa 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -78,14 +78,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "01cdfb1537bd56691bd65a855c5680f43336b402d3c44bf2e3fde2c9522ad39f",
-            "aarch64-linux": "1b91071b2da78c8a2e35113ae4f0705b60e4dbf74626cc1962af68fc1583ce11",
-            "armv7l-linux": "94dfc24c44900795609ce0cb02598a5f40ca9ef10fd685f8939f9142e8aca4ed",
-            "headers": "1whlam8s7n8rz46z3s4mq41079zd5jkkdk4xrppzkgpmcz98rzq1",
-            "x86_64-darwin": "5d84d441d7e3ee4c4a3088426c1da39369cf7bdf96ed709f1f15db5e1d1624df",
-            "x86_64-linux": "1fcc119c2b35d7d6e347bca6c4280111ac87f138d5f53817e8cba10027ef0d88"
+            "aarch64-darwin": "a7616e1fec12241cde5c130e8e05650d702fa6c6b9c2b3a09790e8adaf4bdb82",
+            "aarch64-linux": "b5754231a5d946526b31f97add5d6c6c6a4e77ea5f25c9b10e02b9b4f03ad926",
+            "armv7l-linux": "5b111adf94d6c7be2983b6704285f298133de2ef770590538bdcc17f55849c73",
+            "headers": "0w86j77zm2fahd6a6p7kwwk6nw07cis7c5zchawpgxhnpc8x8ajb",
+            "x86_64-darwin": "38ec29d9bf6f1f73703a6fd68791f62b8eb84faf7497c741c7fbf7ee8cd9faae",
+            "x86_64-linux": "87082e3dc30598c8e484a1a529736c54e3f7844e8023d3ef7f81924e78b255e8"
         },
-        "version": "33.4.5"
+        "version": "33.4.6"
     },
     "34": {
         "hashes": {
