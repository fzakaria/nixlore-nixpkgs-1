From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] electron-source.electron_35: 35.6.0 -> 35.7.0
Date: Fri, 11 Jul 2025 10:57:11 +0000
Message-ID: <424286.patch.1418bab14f4f@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/1418bab14f4fe8de0f4249550b26b60b80e24ea9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v35.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v35.6.0...v35.7.0

(cherry picked from commit 799afa5b2bb3ea8a61be30c3a42f3a0548b2c8cb)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 73ca102ee2bf..31d2ef839577 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -57,10 +57,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-5yRo4cokuojRGS9gZWrhT0M9Gpklbley8nb9h9j5J4c=",
+                    "hash": "sha256-xHAGeN4Zkg2Kmqxt+RjowDwoSdat2elLp/JH+lIs7jw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v35.6.0"
+                    "tag": "v35.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -386,10 +386,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-fGfV1IkJoAMQC49vZPgmoYW6OznOCJ4IIUNUiyLjIKE=",
+                    "hash": "sha256-rp48HOQB13nZJUByXaL8MMkHNFp/V0qtbDZgoFBIcJY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.15.1"
+                    "tag": "v22.16.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1305,8 +1305,8 @@
         },
         "electron_yarn_hash": "1p9gs8s1zhwxvvmi9zb76k5nn1wly4yq0i12ibr0wvw5ls8bbars",
         "modules": "133",
-        "node": "22.15.1",
-        "version": "35.6.0"
+        "node": "22.16.0",
+        "version": "35.7.0"
     },
     "36": {
         "chrome": "136.0.7103.177",
