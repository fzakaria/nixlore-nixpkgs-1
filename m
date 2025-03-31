From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] electron-source.electron_35: 35.0.3 -> 35.1.2
Date: Mon, 31 Mar 2025 19:09:10 +0000
Message-ID: <394984.patch.ec2dee1cd3e5@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/ec2dee1cd3e5d9c6cddb183de503ac26f4240999
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.1.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.0.3...v35.1.2
- Fixes CVE-2025-2783

(cherry picked from commit 2ca5fa4a3f3d968fad0149759cb55cd690dda775)
---
 pkgs/development/tools/electron/info.json | 26 +++++++++++------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index be738267935e..230d05651108 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1918,7 +1918,7 @@
         "version": "34.4.1"
     },
     "35": {
-        "chrome": "134.0.6998.88",
+        "chrome": "134.0.6998.178",
         "chromium": {
             "deps": {
                 "gn": {
@@ -1928,15 +1928,15 @@
                     "version": "2025-01-13"
                 }
             },
-            "version": "134.0.6998.88"
+            "version": "134.0.6998.178"
         },
         "chromium_npm_hash": "sha256-oVoTruhxTymYiGkELd2Oa1wOfjGLtChQZozP4GzOO1A=",
         "deps": {
             "src": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-PRANW/xQKaboL2RuFXuKf/nNt5alTjmgc+aXjR24lMs=",
+                "hash": "sha256-9oFVt+a34Zes3fivgmqRprKPBMjvXWVxfA2J1Q9QWPU=",
                 "postFetch": "rm -r $out/third_party/blink/web_tests; rm -rf $out/third_party/hunspell/tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                "rev": "134.0.6998.88",
+                "rev": "134.0.6998.178",
                 "url": "https://chromium.googlesource.com/chromium/src.git"
             },
             "src/chrome/test/data/perf/canvas_bench": {
@@ -1965,10 +1965,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-pk3vmQUlHfcucwB0RowxQh+9Iakxbty4ogfUeuvp5Ow=",
+                "hash": "sha256-30Y/IhEyoFFXdhe94WP7wBLEsNRvZRs1I7tXSPYWI4Y=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v35.0.3"
+                "rev": "v35.1.2"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
@@ -2352,8 +2352,8 @@
             },
             "src/third_party/icu": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-O9qrAt8lwNBg5LCVz+SfTe48uJx8onVYwn0LRXIhUvY=",
-                "rev": "bbccc2f6efc1b825de5f2c903c48be685cd0cf22",
+                "hash": "sha256-Omv4sp9z44eINXtaE0+1TzIU1q2hWviANA79fmkF78U=",
+                "rev": "c9fb4b3a6fb54aa8c20a03bbcaa0a4a985ffd34b",
                 "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
             },
             "src/third_party/ink/src": {
@@ -2653,8 +2653,8 @@
             },
             "src/third_party/skia": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-Y0KtUKn6DxpxVLRM+jPvUPhPzekTAma1HYs27xlJlkw=",
-                "rev": "fb519f2fe5d4409bc0033a4ae00ab9a7095fe566",
+                "hash": "sha256-tP6DnMeOoVqfTSn6bYXMLiCb4wg5f9uB28KzYMAeBUw=",
+                "rev": "aefbd9403c1b3032ad4cd0281ef312ed262c7125",
                 "url": "https://skia.googlesource.com/skia.git"
             },
             "src/third_party/smhasher/src": {
@@ -2896,14 +2896,14 @@
             },
             "src/v8": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-IE1X6lfMyoXsN+7ebJ3RWXAgpR98AjituL3faQbNag0=",
-                "rev": "a57459aad9ec3ed5f78d9ded700d52e31029efd2",
+                "hash": "sha256-wpz9W/ZurpCT/dGIHGpmdkI3dsXbP8TPNeee2w9zBU8=",
+                "rev": "4f282ae4acae85cdcc8c167cbc296a86d24c1cf6",
                 "url": "https://chromium.googlesource.com/v8/v8.git"
             }
         },
         "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
         "modules": "133",
         "node": "22.14.0",
-        "version": "35.0.3"
+        "version": "35.1.2"
     }
 }
