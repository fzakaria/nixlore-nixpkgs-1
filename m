From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] electron-source.electron_33: 33.0.2 -> 33.3.0
Date: Tue, 10 Dec 2024 23:24:26 +0000
Message-ID: <364060.patch.c6b690e5016b@nixpkgs.nixlore.dev>
In-Reply-To: <364060@nixpkgs.nixlore.dev>
References: <364060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364060/commits/c6b690e5016ba592dba7953c0b3a138e8283e060
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog:
  https://github.com/electron/electron/releases/tag/v33.3.0
- Diff:
  https://github.com/electron/electron/compare/refs/tags/v33.0.2...v33.3.0

(cherry picked from commit b0873cb0e32c12848345cb221b85c9f8eae3c817)
---
 pkgs/development/tools/electron/info.json | 44 +++++++++++------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 9761a5d3d7e6..1fa4ef1d2da6 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1882,7 +1882,7 @@
         "version": "32.2.7"
     },
     "33": {
-        "chrome": "130.0.6723.59",
+        "chrome": "130.0.6723.152",
         "chromium": {
             "deps": {
                 "gn": {
@@ -1892,15 +1892,15 @@
                     "version": "2024-09-09"
                 }
             },
-            "version": "130.0.6723.59"
+            "version": "130.0.6723.152"
         },
         "chromium_npm_hash": "sha256-4w5m/bTMygidlb4TZHMx1Obp784DLxMwrfe1Uvyyfp8=",
         "deps": {
             "src": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-8AsyUWYjYNczlybVCsvR5YEaL+Ak4Sth7ZA5n6gUjss=",
-                "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/third_party/hunspell/tests; rm -r $out/content/test/data; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                "rev": "130.0.6723.59",
+                "hash": "sha256-mrikcQQ77vMwYJ1fxSziS+CwfVAVJq8lBiXPkSsxNhQ=",
+                "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/third_party/hunspell/tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
+                "rev": "130.0.6723.152",
                 "url": "https://chromium.googlesource.com/chromium/src.git"
             },
             "src/chrome/test/data/perf/canvas_bench": {
@@ -1929,10 +1929,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-0Ftjs2hvO7ySECm9U3JFOBtb/VgEHchTfnAoo45sOj8=",
+                "hash": "sha256-tMHiQXOR7ikVkZcmCRA2AljX/+BaVS0B7M8iHmm3NaA=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v33.0.2"
+                "rev": "v33.3.0"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
@@ -1960,8 +1960,8 @@
             },
             "src/third_party/angle": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-k9moMf40yao+FxWT6c/JBu0z/oI+U26LnqUwoweA0SU=",
-                "rev": "21e4b689c009a93f66d61989a713d52bceaf2979",
+                "hash": "sha256-OtpF7+KQzk0MWhgBlNV1DheHywtBMDQIPhGUOss9Dtg=",
+                "rev": "fffbc739779a2df56a464fd6853bbfb24bebb5f6",
                 "url": "https://chromium.googlesource.com/angle/angle.git"
             },
             "src/third_party/angle/third_party/VK-GL-CTS/src": {
@@ -2104,8 +2104,8 @@
             },
             "src/third_party/dawn": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-jc08+1u7+znDkzlQ7vDh85J+iAaEL3Av42SeOtKw0hU=",
-                "rev": "b1d26bc8d238d4759b5e62aaaa1f62048f92e254",
+                "hash": "sha256-T3uqU4eTYDFPrDkUCro/RjNUwCEoFUu6n+wzmkYgO1U=",
+                "rev": "f1041a163d06fb86b082e29260ab53a4637b0e98",
                 "url": "https://dawn.googlesource.com/dawn.git"
             },
             "src/third_party/dawn/third_party/dxc": {
@@ -2158,8 +2158,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-brsMWPV8xleRMMUnrONL23kJyy3C98p59nPkGCMUTM0=",
-                "rev": "b99303161bf24247ed677a5be454dab24ebdced5",
+                "hash": "sha256-gRc2ei5m7a5KVKEMIivPGy1IQqDIaJxUJHLd5k2F+GQ=",
+                "rev": "deee9c11c9f76ef595b7d0b52fcf677d25aac5f2",
                 "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
             },
             "src/third_party/dom_distiller_js/dist": {
@@ -2182,10 +2182,10 @@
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
@@ -2605,8 +2605,8 @@
             },
             "src/third_party/skia": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-u/K96HEBcx1sge4wSf3m4xDkZEoFaxekHafgmC4rjVQ=",
-                "rev": "3c64459d5df2fa9794b277f0959ed8a92552bf4c",
+                "hash": "sha256-jwZUcrrya3xGmcocgvLFYGY75uoRwMJRphKBzjVW73Y=",
+                "rev": "d41eba845cdb7ade07e68f20676675c25e2734fc",
                 "url": "https://skia.googlesource.com/skia.git"
             },
             "src/third_party/smhasher/src": {
@@ -2824,14 +2824,14 @@
             },
             "src/v8": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-D2txyy9f/dNIL0b2qL0YM9/DMUfO9jkWiWZZFNyP2ys=",
-                "rev": "4c685866b13f6ec453f327f0499379672e5b1751",
+                "hash": "sha256-2AfHUG0THFgOcRGA1CZJMdakxXuX4iyiFCO+5PeTfNM=",
+                "rev": "526ebc5576bd2342a8266cf69e29775cc3033386",
                 "url": "https://chromium.googlesource.com/v8/v8.git"
             }
         },
-        "electron_yarn_hash": "0x3hk02diq4ss2405m44r4nb144h213vqr5hr4gmy04p6drk76qv",
+        "electron_yarn_hash": "0bzsswcg62b39xinq5vikk7qz7d15276s2vc15v1gcb5wvh05ff8",
         "modules": "130",
-        "node": "20.18.0",
-        "version": "33.0.2"
+        "node": "20.18.1",
+        "version": "33.3.0"
     }
 }
