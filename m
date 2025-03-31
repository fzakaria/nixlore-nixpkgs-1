From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] electron-chromedriver_33: 33.4.5 -> 33.4.6
Date: Mon, 31 Mar 2025 19:08:57 +0000
Message-ID: <394984.patch.6607aba3f794@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/6607aba3f7946959a232f38b488c3721a11b2392
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.5...v33.4.6
- Fixes CVE-2025-1920

(cherry picked from commit 69d7e249ebae757f69b0de76152abbadb579d563)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 6df4fec0a3c0..a1ae776bb1d0 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,14 +45,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "3cb2951e2591648e0d55f52b14d0743cca22dbdff5b832a5616434a68f24f3c2",
-            "aarch64-linux": "dbb5dccda630f37e52d6dd09be9f26cacbead7981b2bf4ab7fd0cb8793e1ef2c",
-            "armv7l-linux": "aaf4c2e562a0c9bbcaf72cd652531376d31cbe9745a4e811b904e32448a3bd8b",
-            "headers": "1whlam8s7n8rz46z3s4mq41079zd5jkkdk4xrppzkgpmcz98rzq1",
-            "x86_64-darwin": "c9721607e7c6e86986d05bf9bf3ea9674b1409516aa1a6956d0c8537a4995fa2",
-            "x86_64-linux": "6377a8be4424a1469f54ecc68d64b757d16b55c9f942eae97149610e1347588f"
+            "aarch64-darwin": "81c9cd7f694e51f0969fc6f265af2676f6ffa7f70cd83f1a774f857a39550fb8",
+            "aarch64-linux": "18aa9643499628a46288945ade422cb7b33b265ef190e805662ff030e1ac4f55",
+            "armv7l-linux": "dcd91ddd204b1f8b435b476b721757ac6db0b1d781cfcc26132a9e9d8fb6a5cf",
+            "headers": "0w86j77zm2fahd6a6p7kwwk6nw07cis7c5zchawpgxhnpc8x8ajb",
+            "x86_64-darwin": "6f1cb522426a4e9b2a9b27097296400bc623e4bc056eb3a4a3bb16cf106ad0de",
+            "x86_64-linux": "44831e32d223c131b8a2f7b88bc127946dc2d700f8f6b4c2252dc6429f68cf4e"
         },
-        "version": "33.4.5"
+        "version": "33.4.6"
     },
     "34": {
         "hashes": {
