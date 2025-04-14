From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] electron-source.electron_33: 33.4.8 -> 33.4.9
Date: Mon, 14 Apr 2025 14:14:18 +0000
Message-ID: <398574.patch.5f3ba4f25df5@nixpkgs.nixlore.dev>
In-Reply-To: <398574@nixpkgs.nixlore.dev>
References: <398574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398574/commits/5f3ba4f25df57a4ff8ad39dc2ea24b312ce8eae6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.8...v33.4.9
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 08673da08fec..7a666b5faf9c 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -57,10 +57,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-mvDHVVjrKoeg2E2ucAGTsjnMRDqcrqr3QlDoCmxHQJY=",
+                    "hash": "sha256-hmOlSNtmPW1zOkDa3IwalB+mql/ShN+Vd62UPAYKCIc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v33.4.8"
+                    "rev": "v33.4.9"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1258,7 +1258,7 @@
         "electron_yarn_hash": "0bzsswcg62b39xinq5vikk7qz7d15276s2vc15v1gcb5wvh05ff8",
         "modules": "130",
         "node": "20.18.3",
-        "version": "33.4.8"
+        "version": "33.4.9"
     },
     "34": {
         "chrome": "132.0.6834.210",
