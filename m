From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] electron_27: 27.2.1 -> 27.2.2
Date: Sat, 13 Jan 2024 23:34:48 +0000
Message-ID: <280838.patch.52dd46f57737@nixpkgs.nixlore.dev>
In-Reply-To: <280838@nixpkgs.nixlore.dev>
References: <280838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280838/commits/52dd46f57737ae954e1d86acd82d9d3232a6d467
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efd9fdfbb413e69e0d810fb72cdc941a50bdcb8e)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index a3230cc29eb7..bed814075b35 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -895,10 +895,10 @@
         "deps": {
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-695wQ4JKMWTLE/ZNn9LCFkhn2xsn5Roce8AZ1LYEJKI=",
+                "hash": "sha256-C9Oj6xuPFnj5Wh+VeeXc9AJ3Pgxq+SGn624OFWseO4M=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v27.2.1"
+                "rev": "v27.2.2"
             },
             "src": {
                 "fetcher": "fetchFromGitiles",
@@ -1765,7 +1765,7 @@
                 "rev": "78d3966b3c331292ea29ec38661b25df0a245948"
             }
         },
-        "version": "27.2.1",
+        "version": "27.2.2",
         "modules": "118",
         "chrome": "118.0.5993.159",
         "node": "18.17.1",
