From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] electron-source.electron_32: 32.2.7 -> 32.2.8
Date: Tue, 07 Jan 2025 17:45:55 +0000
Message-ID: <371868.patch.d983ac05d356@nixpkgs.nixlore.dev>
In-Reply-To: <371868@nixpkgs.nixlore.dev>
References: <371868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371868/commits/d983ac05d356e35fb57d88acbb62a91a56aab198
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v32.2.8
- Diff: https://github.com/electron/electron/compare/refs/tags/v32.2.7...v32.2.8
- Fixes CVE-2024-12053
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 1fa4ef1d2da6..09959c7fba09 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -988,10 +988,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-gdJraz3wgF+n8+1tM7R50LGaE8Ls1AHRsHX7BxJZnJ0=",
+                "hash": "sha256-TLTgZMpIqmdCPh+b45YDmWVGWrl4LmB0xqRfv0bc3o4=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v32.2.7"
+                "rev": "v32.2.8"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
@@ -1879,7 +1879,7 @@
         "electron_yarn_hash": "122y1vnizwg0rwz8qf37mvpa0i78141y98wn4h11l6b9gyshrs65",
         "modules": "128",
         "node": "20.18.1",
-        "version": "32.2.7"
+        "version": "32.2.8"
     },
     "33": {
         "chrome": "130.0.6723.152",
