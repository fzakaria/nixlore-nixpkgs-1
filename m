From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] electron-source.electron_33: 33.4.6 -> 33.4.8
Date: Sun, 23 Mar 2025 17:53:21 +0000
Message-ID: <392461.patch.0675251e3115@nixpkgs.nixlore.dev>
In-Reply-To: <392461@nixpkgs.nixlore.dev>
References: <392461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392461/commits/0675251e31153936850a4fa14e0d864ead39b227
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.8
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.6...v33.4.8
- Fixes CVE-2025-2783
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 06b9653bf45e..38548b83b8dd 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -47,10 +47,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-jql2U+pmXqwrCoVdLVhbRD/G49r6lH1IkyI8kYbGC5I=",
+                "hash": "sha256-mvDHVVjrKoeg2E2ucAGTsjnMRDqcrqr3QlDoCmxHQJY=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v33.4.6"
+                "rev": "v33.4.8"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
@@ -950,7 +950,7 @@
         "electron_yarn_hash": "0bzsswcg62b39xinq5vikk7qz7d15276s2vc15v1gcb5wvh05ff8",
         "modules": "130",
         "node": "20.18.3",
-        "version": "33.4.6"
+        "version": "33.4.8"
     },
     "34": {
         "chrome": "132.0.6834.210",
