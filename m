From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] electron-source.electron_34: 34.5.0 -> 34.5.1
Date: Tue, 22 Apr 2025 13:06:19 +0000
Message-ID: <400842.patch.4a21746bf37e@nixpkgs.nixlore.dev>
In-Reply-To: <400842@nixpkgs.nixlore.dev>
References: <400842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400842/commits/4a21746bf37ef7e8a92b7b51bd944e5497ec5dfc
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.5.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.5.0...v34.5.1

(cherry picked from commit 7aefc00532c224e5d233b59bf99907abb8b5fc1f)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 7a666b5faf9c..4e01448c631e 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1318,10 +1318,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-azo3XHWccI9jmmFx1Ck83861Eu/jF64J+rz3uudeFe0=",
+                    "hash": "sha256-Ka85ecw/PQ8lqWiQ/eJTOJqx8VYUej0b+YsG17eTdC8=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v34.5.0"
+                    "rev": "v34.5.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2535,7 +2535,7 @@
         "electron_yarn_hash": "10ny8cj2m8wn8zb5ljsfc8rpv6y4rp049zv5i5slyk3lj2zpgr6y",
         "modules": "132",
         "node": "20.19.0",
-        "version": "34.5.0"
+        "version": "34.5.1"
     },
     "35": {
         "chrome": "134.0.6998.179",
