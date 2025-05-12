From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] electron-source.electron_36: 36.1.0 -> 36.2.0
Date: Mon, 12 May 2025 11:11:46 +0000
Message-ID: <406425.patch.a71d6e5d6c73@nixpkgs.nixlore.dev>
In-Reply-To: <406425@nixpkgs.nixlore.dev>
References: <406425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406425/commits/a71d6e5d6c73634931e9f02f87cff957c119d84c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.1.0...v36.2.0

(cherry picked from commit 39926be5701ed711624702146222aed8b5048e13)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index dffd668c9f70..085c4bcc2dbc 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -3904,10 +3904,10 @@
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
@@ -4233,10 +4233,10 @@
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
@@ -5168,7 +5168,7 @@
         },
         "electron_yarn_hash": "195amc05nj4p1x0mqi04m3qgw15k7fj62lw0xbrjz5iyjdyrdxan",
         "modules": "135",
-        "node": "22.14.0",
-        "version": "36.1.0"
+        "node": "22.15.0",
+        "version": "36.2.0"
     }
 }
