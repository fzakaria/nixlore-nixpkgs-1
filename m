From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] electron-source.electron_35: 35.7.0 -> 35.7.1
Date: Fri, 04 Jul 2025 13:47:50 +0000
Message-ID: <422423.patch.6ae4fbb8c18d@nixpkgs.nixlore.dev>
In-Reply-To: <422423@nixpkgs.nixlore.dev>
References: <422423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422423/commits/6ae4fbb8c18d1d5e889b56646803dcd34e0c03da
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.7.0...v35.7.1
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 3650dab85a4e..592732a1fdec 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -57,10 +57,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-xHAGeN4Zkg2Kmqxt+RjowDwoSdat2elLp/JH+lIs7jw=",
+                    "hash": "sha256-jdLAmuRf4nw/N8J7FDZwdG/+BXcoD2zVLsur+iNT4gM=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v35.7.0"
+                    "tag": "v35.7.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1306,7 +1306,7 @@
         "electron_yarn_hash": "1p9gs8s1zhwxvvmi9zb76k5nn1wly4yq0i12ibr0wvw5ls8bbars",
         "modules": "133",
         "node": "22.16.0",
-        "version": "35.7.0"
+        "version": "35.7.1"
     },
     "36": {
         "chrome": "136.0.7103.177",
