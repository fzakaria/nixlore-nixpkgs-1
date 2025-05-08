From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] electron-source.electron_36: 36.1.0 -> 36.2.0
Date: Thu, 08 May 2025 19:28:02 +0000
Message-ID: <405337.patch.e624b25ee0f2@nixpkgs.nixlore.dev>
In-Reply-To: <405337@nixpkgs.nixlore.dev>
References: <405337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405337/commits/e624b25ee0f20fa243d6091301ed059f14844d50
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.1.0...v36.2.0
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 48ec900aa729..6e7510d3e8a5 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2643,10 +2643,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-A0/PXVPEtDKtLuy5oUQOyB8TsmvUWgdAGn0cq4k4+14=",
+                    "hash": "sha256-mErVGqPBvplWEEOnEFnEdxDU34jc5YECLj18rU7E/XM=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v36.1.0"
+                    "rev": "v36.2.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2972,10 +2972,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-bJPSHe3CsL9T1SYwC8hyDbAMqj/5WvgM8VqQU9mpVww=",
+                    "hash": "sha256-KXhkO1qKbf7/KktyLQcPGEzcIErsIKAUE89oGTP2mbI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "rev": "v22.14.0"
+                    "rev": "v22.15.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3907,7 +3907,7 @@
         },
         "electron_yarn_hash": "195amc05nj4p1x0mqi04m3qgw15k7fj62lw0xbrjz5iyjdyrdxan",
         "modules": "135",
-        "node": "22.14.0",
-        "version": "36.1.0"
+        "node": "22.15.0",
+        "version": "36.2.0"
     }
 }
