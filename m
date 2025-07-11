From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "electron-source.electron_36: 36.7.0 -> 36.7.1"
Date: Fri, 11 Jul 2025 19:56:19 +0000
Message-ID: <424408.patch.d1d6c42ba1c1@nixpkgs.nixlore.dev>
In-Reply-To: <424408@nixpkgs.nixlore.dev>
References: <424408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424408/commits/d1d6c42ba1c153ca9b533283e178e2f1f13d88b3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e7456fb8d5b15b06dcadf012762ee81f15cb82d7.

Upstream yanked release.
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 486a891155e5..6895724e5c91 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1366,10 +1366,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-Y6OnTmAleyYsmUn/F6kOFNkA4x+QQt00mx97UNWVIWU=",
+                    "hash": "sha256-s5EZATCaAmd1y4Ryfc7whF+qmfSGUdmMY7Ws/PBpJt0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.7.1"
+                    "tag": "v36.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2631,7 +2631,7 @@
         "electron_yarn_hash": "10n86jnzcq8kh0nk29ljw9wi1fgj13f07h92b009i1dryagliyrs",
         "modules": "135",
         "node": "22.17.0",
-        "version": "36.7.1"
+        "version": "36.7.0"
     },
     "37": {
         "chrome": "138.0.7204.97",
