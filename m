From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] electron-source.electron_36: 36.7.0 -> 36.7.1
Date: Fri, 11 Jul 2025 10:57:21 +0000
Message-ID: <424286.patch.d392300648c7@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/d392300648c7ed70bfbe1939b950df1ed93b5917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.7.0...v36.7.1

(cherry picked from commit e7456fb8d5b15b06dcadf012762ee81f15cb82d7)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 592732a1fdec..fd4a426cbf6a 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1366,10 +1366,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-s5EZATCaAmd1y4Ryfc7whF+qmfSGUdmMY7Ws/PBpJt0=",
+                    "hash": "sha256-Y6OnTmAleyYsmUn/F6kOFNkA4x+QQt00mx97UNWVIWU=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.7.0"
+                    "tag": "v36.7.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2631,7 +2631,7 @@
         "electron_yarn_hash": "10n86jnzcq8kh0nk29ljw9wi1fgj13f07h92b009i1dryagliyrs",
         "modules": "135",
         "node": "22.17.0",
-        "version": "36.7.0"
+        "version": "36.7.1"
     },
     "37": {
         "chrome": "138.0.7204.97",
