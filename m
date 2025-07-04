From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] electron-source.electron_37: 37.2.0 -> 37.2.1
Date: Fri, 04 Jul 2025 13:47:52 +0000
Message-ID: <422423.patch.0b4adfee4d87@nixpkgs.nixlore.dev>
In-Reply-To: <422423@nixpkgs.nixlore.dev>
References: <422423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422423/commits/0b4adfee4d8762ff809785e82625e19eead591e4
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.0...v37.2.1
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index fd4a426cbf6a..cd036c46e4ee 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2691,10 +2691,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-j2yJnLFeP7hKD0IceSQLDZPjIRaxmyEkseuznyhnL/c=",
+                    "hash": "sha256-iJiKkKLDbcXnWDi0ZHq6xHB65cm1GsU1gffCPQSNc3Q=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.2.0"
+                    "tag": "v37.2.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3964,6 +3964,6 @@
         "electron_yarn_hash": "10n86jnzcq8kh0nk29ljw9wi1fgj13f07h92b009i1dryagliyrs",
         "modules": "136",
         "node": "22.17.0",
-        "version": "37.2.0"
+        "version": "37.2.1"
     }
 }
