From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] electron-source.electron_35: 35.2.0 -> 35.2.1
Date: Fri, 25 Apr 2025 10:20:36 +0000
Message-ID: <401697.patch.d90cf06e0d0c@nixpkgs.nixlore.dev>
In-Reply-To: <401697@nixpkgs.nixlore.dev>
References: <401697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401697/commits/d90cf06e0d0cdc826ff1cc8f282ff99c4ff48429
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.2.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.2.0...v35.2.1
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6f789ecb0565..2039833e599b 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2595,10 +2595,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-9svv7kEnZqgwyE9LnuBTIiUguZdgCHUkkupxtpUGcKQ=",
+                    "hash": "sha256-5+LqyQs8wC7EwmO3/YSGsvb+JNBPliycNSrLLUBeNnM=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v35.2.0"
+                    "rev": "v35.2.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3844,6 +3844,6 @@
         "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
         "modules": "133",
         "node": "22.14.0",
-        "version": "35.2.0"
+        "version": "35.2.1"
     }
 }
