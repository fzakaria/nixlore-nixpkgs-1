From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] electron-source.electron_34: 34.5.3 -> 34.5.5
Date: Mon, 12 May 2025 11:11:44 +0000
Message-ID: <406425.patch.ef13a4a1fce5@nixpkgs.nixlore.dev>
In-Reply-To: <406425@nixpkgs.nixlore.dev>
References: <406425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406425/commits/ef13a4a1fce5fccaebf770d7c1decdd64211bd00
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.5.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.5.3...v34.5.5

(cherry picked from commit e770d9332904de5cdba9e2d2a513c1177dd8f213)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 3aa8b5c68925..db75417f6cd9 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1318,10 +1318,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-EKqpKTuNmZhjrblE4TkDRrdieb6kNLfLubNU3hpfqLI=",
+                    "hash": "sha256-NdeVWtmGpBqUuRtPBc0xLn7z4YNZ9p765a9nM3XdjCw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v34.5.3"
+                    "rev": "v34.5.5"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1655,10 +1655,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-y2goL+xmyHPe3NXj1/bxmY98fUrgjP6bim0T0sWjBgw=",
+                    "hash": "sha256-vc3Ztw8m0P96QoCjtyu2Nb0TpVMu9ifrVlkJY15aVbE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "rev": "v20.19.0"
+                    "rev": "v20.19.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2534,8 +2534,8 @@
         },
         "electron_yarn_hash": "10ny8cj2m8wn8zb5ljsfc8rpv6y4rp049zv5i5slyk3lj2zpgr6y",
         "modules": "132",
-        "node": "20.19.0",
-        "version": "34.5.3"
+        "node": "20.19.1",
+        "version": "34.5.5"
     },
     "35": {
         "chrome": "134.0.6998.205",
