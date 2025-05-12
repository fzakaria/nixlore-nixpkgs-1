From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] electron-source.electron_35: 35.2.1 -> 35.3.0
Date: Mon, 12 May 2025 11:11:45 +0000
Message-ID: <406425.patch.c66cea4c3a44@nixpkgs.nixlore.dev>
In-Reply-To: <406425@nixpkgs.nixlore.dev>
References: <406425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406425/commits/c66cea4c3a4448e4ff02f620e977881ea502b3a0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.3.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.2.1...v35.3.0

(cherry picked from commit c6c6ce650e000462eae70e0888749cee45fb32b7)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index db75417f6cd9..dffd668c9f70 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2595,10 +2595,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-5+LqyQs8wC7EwmO3/YSGsvb+JNBPliycNSrLLUBeNnM=",
+                    "hash": "sha256-rRrXXuCfS9X+00u7/18A3m8V+k9MK0QITuheQlHFZdQ=",
                     "owner": "electron",
                     "repo": "electron",
-                    "rev": "v35.2.1"
+                    "rev": "v35.3.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3844,7 +3844,7 @@
         "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
         "modules": "133",
         "node": "22.14.0",
-        "version": "35.2.1"
+        "version": "35.3.0"
     },
     "36": {
         "chrome": "136.0.7103.49",
