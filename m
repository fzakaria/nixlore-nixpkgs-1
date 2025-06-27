From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] electron-source.electron_35: 35.5.1 -> 35.6.0
Date: Fri, 27 Jun 2025 18:12:06 +0000
Message-ID: <420597.patch.f3e7a1892ecf@nixpkgs.nixlore.dev>
In-Reply-To: <420597@nixpkgs.nixlore.dev>
References: <420597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420597/commits/f3e7a1892ecf405c535caa14d127ab6c1d05e3d4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.6.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.5.1...v35.6.0

(cherry picked from commit 61223eee374a9f15f08a16bc5166609317bc0f15)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6994ce93c833..66a1203fa894 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1334,10 +1334,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-jIEeMTY8D4o2cCmk2RupGKu9HTVFjNI+90QZlXNrOWM=",
+                    "hash": "sha256-5yRo4cokuojRGS9gZWrhT0M9Gpklbley8nb9h9j5J4c=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v35.5.1"
+                    "tag": "v35.6.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2583,7 +2583,7 @@
         "electron_yarn_hash": "1p9gs8s1zhwxvvmi9zb76k5nn1wly4yq0i12ibr0wvw5ls8bbars",
         "modules": "133",
         "node": "22.15.1",
-        "version": "35.5.1"
+        "version": "35.6.0"
     },
     "36": {
         "chrome": "136.0.7103.177",
