From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] electron-source.electron_35: 35.1.5 -> 35.2.0
Date: Tue, 22 Apr 2025 13:06:33 +0000
Message-ID: <400842.patch.40bedb927f4e@nixpkgs.nixlore.dev>
In-Reply-To: <400842@nixpkgs.nixlore.dev>
References: <400842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400842/commits/40bedb927f4e4755b3edb43deead8685861c8bc7
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.1.5...v35.2.0

(cherry picked from commit 367b9ac665b72e9e40d6c339b02ede4924571c15)
---
 pkgs/development/tools/electron/info.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 56c85b448ee3..6a4c92c019d7 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2538,7 +2538,7 @@
         "version": "34.5.1"
     },
     "35": {
-        "chrome": "134.0.6998.179",
+        "chrome": "134.0.6998.205",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2548,15 +2548,15 @@
                     "version": "2025-01-13"
                 }
             },
-            "version": "134.0.6998.179"
+            "version": "134.0.6998.205"
         },
         "chromium_npm_hash": "sha256-oVoTruhxTymYiGkELd2Oa1wOfjGLtChQZozP4GzOO1A=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-DI59KsXSy7xQIdHSpl++4S26sLP6lHqMGx1U1xi+pZY=",
+                    "hash": "sha256-LL0lmb23zTjOwi8Sbz0Vb3Nj3ptqpRL/5V5rI8vXu0U=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "rev": "134.0.6998.179",
+                    "rev": "134.0.6998.205",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2595,10 +2595,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-cOPfVqfSOiq+wI+3Nbz6ejQZ6UabeL5G/XvSXL8HozM=",
+                    "hash": "sha256-9svv7kEnZqgwyE9LnuBTIiUguZdgCHUkkupxtpUGcKQ=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v35.1.5"
+                    "rev": "v35.2.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3511,8 +3511,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-tP6DnMeOoVqfTSn6bYXMLiCb4wg5f9uB28KzYMAeBUw=",
-                    "rev": "aefbd9403c1b3032ad4cd0281ef312ed262c7125",
+                    "hash": "sha256-QIWB5fVCo9r+AKE8MeeKLEpcWYG6lCfBzxNDR2yD3kg=",
+                    "rev": "b467149a72ca10a2e46345a1e5cd031ce8637023",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3844,6 +3844,6 @@
         "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
         "modules": "133",
         "node": "22.14.0",
-        "version": "35.1.5"
+        "version": "35.2.0"
     }
 }
