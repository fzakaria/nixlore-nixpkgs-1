From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] electron-source.electron_32: 32.2.2 -> 32.2.7
Date: Tue, 10 Dec 2024 23:24:40 +0000
Message-ID: <364061.patch.9331a63fec68@nixpkgs.nixlore.dev>
In-Reply-To: <364061@nixpkgs.nixlore.dev>
References: <364061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364061/commits/9331a63fec6819f3bee931d1ab11e87fabe50967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog:
  https://github.com/electron/electron/releases/tag/v32.2.7
- Diff:
  https://github.com/electron/electron/compare/refs/tags/v32.2.2...v32.2.7

(cherry picked from commit 0b9542d99d9cd9a1e277b312b2e91d54f8703b2a)
---
 pkgs/development/tools/electron/info.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 9b9e28574f8a..9761a5d3d7e6 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -958,7 +958,7 @@
             "src": {
                 "fetcher": "fetchFromGitiles",
                 "hash": "sha256-6Rtd3eu9z7yvzmMaSGjvTCXt29f9cAXFc1IVT0otQ2I=",
-                "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/third_party/hunspell/tests; rm -r $out/content/test/data; rm -r $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
+                "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/third_party/hunspell/tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
                 "rev": "128.0.6613.186",
                 "url": "https://chromium.googlesource.com/chromium/src.git"
             },
@@ -988,10 +988,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-RrQMeFf3notm96BJJgctXU/0azABY4axQ8VIEQsG4Gk=",
+                "hash": "sha256-gdJraz3wgF+n8+1tM7R50LGaE8Ls1AHRsHX7BxJZnJ0=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v32.2.2"
+                "rev": "v32.2.7"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
@@ -1235,10 +1235,10 @@
             },
             "src/third_party/electron_node": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-gm0mJNq6RVWfSsy7vxz44zz0OKjoH50APKOkOnI+Is8=",
+                "hash": "sha256-sUbqRJTFMuGhNHNwGZmAqNfw0t6ms8WpAeCSGjNX7Cw=",
                 "owner": "nodejs",
                 "repo": "node",
-                "rev": "v20.18.0"
+                "rev": "v20.18.1"
             },
             "src/third_party/emoji-segmenter/src": {
                 "fetcher": "fetchFromGitiles",
@@ -1876,10 +1876,10 @@
                 "url": "https://chromium.googlesource.com/v8/v8.git"
             }
         },
-        "electron_yarn_hash": "19iw16qs4h6b1bcmkkqxhhcgxnl2r6qf57w7dr76vbl0zhmhlyf9",
+        "electron_yarn_hash": "122y1vnizwg0rwz8qf37mvpa0i78141y98wn4h11l6b9gyshrs65",
         "modules": "128",
-        "node": "20.18.0",
-        "version": "32.2.2"
+        "node": "20.18.1",
+        "version": "32.2.7"
     },
     "33": {
         "chrome": "130.0.6723.59",
