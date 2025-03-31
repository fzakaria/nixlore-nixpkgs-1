From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] electron-chromedriver_33: 33.4.6 -> 33.4.8
Date: Mon, 31 Mar 2025 19:09:03 +0000
Message-ID: <394984.patch.571001759808@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/5710017598081a5166dde150fe1b414d11a0d568
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.8
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.6...v33.4.8
- Fixes CVE-2025-2783

(cherry picked from commit b7e6e2700eb01381019c181fc5e100d40b1fa789)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 8edf2638fded..aa58f983b44e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,14 +45,14 @@
     },
     "33": {
         "hashes": {
-            "aarch64-darwin": "81c9cd7f694e51f0969fc6f265af2676f6ffa7f70cd83f1a774f857a39550fb8",
-            "aarch64-linux": "18aa9643499628a46288945ade422cb7b33b265ef190e805662ff030e1ac4f55",
-            "armv7l-linux": "dcd91ddd204b1f8b435b476b721757ac6db0b1d781cfcc26132a9e9d8fb6a5cf",
-            "headers": "0w86j77zm2fahd6a6p7kwwk6nw07cis7c5zchawpgxhnpc8x8ajb",
-            "x86_64-darwin": "6f1cb522426a4e9b2a9b27097296400bc623e4bc056eb3a4a3bb16cf106ad0de",
-            "x86_64-linux": "44831e32d223c131b8a2f7b88bc127946dc2d700f8f6b4c2252dc6429f68cf4e"
+            "aarch64-darwin": "70fd7d0e788c76f750f50e09ac12956cb2393ae8160f412b48bd32da076d53c4",
+            "aarch64-linux": "e3edec29ac7a4dff69957b7848de324816c68215ba413d5536f934ea3b41c362",
+            "armv7l-linux": "67de15769a70713c7422bd6eb1390f4150e83218e5bdba7409eaaa429c640b1b",
+            "headers": "1ji9mxjh2pigx1ldvp6m9ydlkcyvl6mrrpqsbvzvxd2spppzih0d",
+            "x86_64-darwin": "476d91e836986d49518da86869a2b923417718d8be008ef50738ef5920a995ba",
+            "x86_64-linux": "8109a11081311b94b2fbf38cb9e505857aaf5dbc952cc5d0c2fd6477603084f6"
         },
-        "version": "33.4.6"
+        "version": "33.4.8"
     },
     "34": {
         "hashes": {
