From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] electron-source.electron_34: 34.3.4 -> 34.4.1
Date: Mon, 31 Mar 2025 19:09:09 +0000
Message-ID: <394984.patch.2c29caafb012@nixpkgs.nixlore.dev>
In-Reply-To: <394984@nixpkgs.nixlore.dev>
References: <394984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394984/commits/2c29caafb012cca7c3274ebef5a9dbc467282888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.3.4...v34.4.1
- Fixes CVE-2025-2783

(cherry picked from commit 06e31c5c89452e6190b5716bfc962432297b85b4)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 38548b83b8dd..be738267935e 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1000,10 +1000,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-8VmE8o0YHV4C8S29ATDBUXvk1mq9VjD3f+iRTkTdyDI=",
+                "hash": "sha256-q4StFkSb6IbTJ7rC2qiKOyEwLCErNuK5r/iSFEmTSYo=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v34.3.4"
+                "rev": "v34.4.1"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
@@ -1915,7 +1915,7 @@
         "electron_yarn_hash": "10ny8cj2m8wn8zb5ljsfc8rpv6y4rp049zv5i5slyk3lj2zpgr6y",
         "modules": "132",
         "node": "20.18.3",
-        "version": "34.3.4"
+        "version": "34.4.1"
     },
     "35": {
         "chrome": "134.0.6998.88",
