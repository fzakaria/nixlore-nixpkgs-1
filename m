From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] electron-source.electron_36: 36.6.0 -> 36.7.0
Date: Fri, 11 Jul 2025 10:57:12 +0000
Message-ID: <424286.patch.cae125c98a50@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/cae125c98a50de100ce267e72f498a22ad1dbd35
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.6.0...v36.7.0

(cherry picked from commit 4d5441a6d9d457049fd790d274c54d4cf91d15c1)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 31d2ef839577..f994b6139642 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1366,10 +1366,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-wqrEmC+nWLQtrTk3hIH4n3f9/uOYBX9H8VfooTqnues=",
+                    "hash": "sha256-s5EZATCaAmd1y4Ryfc7whF+qmfSGUdmMY7Ws/PBpJt0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.6.0"
+                    "tag": "v36.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1695,10 +1695,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-rp48HOQB13nZJUByXaL8MMkHNFp/V0qtbDZgoFBIcJY=",
+                    "hash": "sha256-UFKajmYdtI645aCY8lX8X7mCZv7/k458u72cnqk25RI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.16.0"
+                    "tag": "v22.17.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2630,8 +2630,8 @@
         },
         "electron_yarn_hash": "10n86jnzcq8kh0nk29ljw9wi1fgj13f07h92b009i1dryagliyrs",
         "modules": "135",
-        "node": "22.16.0",
-        "version": "36.6.0"
+        "node": "22.17.0",
+        "version": "36.7.0"
     },
     "37": {
         "chrome": "138.0.7204.35",
