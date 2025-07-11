From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] electron-source.electron_37: 37.2.0 -> 37.2.1
Date: Fri, 11 Jul 2025 10:57:22 +0000
Message-ID: <424286.patch.9d80afbbd068@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286/commits/9d80afbbd068567d04f2668b243e1970b45e5b18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.0...v37.2.1

(cherry picked from commit e971fb0e7a7567ef54c1dfa164ff71f799ba2381)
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
