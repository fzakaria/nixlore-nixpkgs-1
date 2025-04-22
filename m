From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] electron-source.electron_33: 33.4.9 -> 33.4.10
Date: Tue, 22 Apr 2025 13:06:35 +0000
Message-ID: <400842.patch.b5d0e585c540@nixpkgs.nixlore.dev>
In-Reply-To: <400842@nixpkgs.nixlore.dev>
References: <400842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400842/commits/b5d0e585c54029761c83565e75614e33706c7d82
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.9...v33.4.10

(cherry picked from commit d5b9cf4f81f555036651e824a7691369c5a7c679)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6e8530a1925b..41f7c2dcd1bc 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -57,10 +57,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-hmOlSNtmPW1zOkDa3IwalB+mql/ShN+Vd62UPAYKCIc=",
+                    "hash": "sha256-5r6sCfGOwMJhn20LIKxeaM1AyHbN0jgr1YxhFvCxZo0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v33.4.9"
+                    "rev": "v33.4.10"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1258,7 +1258,7 @@
         "electron_yarn_hash": "0bzsswcg62b39xinq5vikk7qz7d15276s2vc15v1gcb5wvh05ff8",
         "modules": "130",
         "node": "20.18.3",
-        "version": "33.4.9"
+        "version": "33.4.10"
     },
     "34": {
         "chrome": "132.0.6834.210",
