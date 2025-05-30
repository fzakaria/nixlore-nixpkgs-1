From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-source.electron_35: 35.3.0 -> 35.5.0
Date: Fri, 30 May 2025 11:20:11 +0000
Message-ID: <412314.patch.a7040312cf54@nixpkgs.nixlore.dev>
In-Reply-To: <412314@nixpkgs.nixlore.dev>
References: <412314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412314/commits/a7040312cf548c0f11cb2ae20f45bf67616cfbbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.5.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.3.0...v35.5.0
- Fixes CVE-2025-4609
- Fixes CVE-2025-4664

(cherry picked from commit 921a5ffa402484907ac7e65edce9e48b49ae79e4)
---
 pkgs/development/tools/electron/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6aa1c50b1aeb..791c226661c3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1334,10 +1334,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-rRrXXuCfS9X+00u7/18A3m8V+k9MK0QITuheQlHFZdQ=",
+                    "hash": "sha256-+Kj09hzwmAs5UvzV2wkBY4pPJDDNNmdIcjWXAbfrwz0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v35.3.0"
+                    "tag": "v35.5.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1663,10 +1663,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-bJPSHe3CsL9T1SYwC8hyDbAMqj/5WvgM8VqQU9mpVww=",
+                    "hash": "sha256-fGfV1IkJoAMQC49vZPgmoYW6OznOCJ4IIUNUiyLjIKE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.14.0"
+                    "tag": "v22.15.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2580,10 +2580,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
+        "electron_yarn_hash": "1p9gs8s1zhwxvvmi9zb76k5nn1wly4yq0i12ibr0wvw5ls8bbars",
         "modules": "133",
-        "node": "22.14.0",
-        "version": "35.3.0"
+        "node": "22.15.1",
+        "version": "35.5.0"
     },
     "36": {
         "chrome": "136.0.7103.49",
