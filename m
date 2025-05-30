From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] electron-source.electron_34: 34.5.5 -> 34.5.7
Date: Fri, 30 May 2025 11:20:10 +0000
Message-ID: <412314.patch.0f5632950833@nixpkgs.nixlore.dev>
In-Reply-To: <412314@nixpkgs.nixlore.dev>
References: <412314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412314/commits/0f5632950833996c9398215b97a3bd7d5b9c7421
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v34.5.7
- Diff: https://github.com/electron/electron/compare/refs/tags/v34.5.5...v34.5.7
- Fixes CVE-2025-4609
- Fixes CVE-2025-4664

(cherry picked from commit 0069117d96137b8cf5ad05e631446f347b99b7f5)
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 17f7bf015873..6aa1c50b1aeb 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -57,10 +57,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-NdeVWtmGpBqUuRtPBc0xLn7z4YNZ9p765a9nM3XdjCw=",
+                    "hash": "sha256-V393R2leEFjj337xVnqo9hlSn7rq44n2PnLcaUrYQ4M=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v34.5.5"
+                    "tag": "v34.5.7"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1271,10 +1271,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "10ny8cj2m8wn8zb5ljsfc8rpv6y4rp049zv5i5slyk3lj2zpgr6y",
+        "electron_yarn_hash": "0gh5bcsh23s3rqxqc2l3jz5vjb553sk0a1jycn94zm821pc3csd2",
         "modules": "132",
         "node": "20.19.1",
-        "version": "34.5.5"
+        "version": "34.5.7"
     },
     "35": {
         "chrome": "134.0.6998.205",
