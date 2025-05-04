From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defaultPkgConfigPackages.orte: drop
Date: Sun, 04 May 2025 14:27:42 +0000
Message-ID: <404127.patch.be4ef836aac9@nixpkgs.nixlore.dev>
In-Reply-To: <404127@nixpkgs.nixlore.dev>
References: <404127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404127/commits/be4ef836aac903a434710d44f14a75c99ffc1ca1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

our current openmpi package does not include orte.pc any since https://github.com/NixOS/nixpkgs/pull/327438 got merged
---
 pkgs/top-level/pkg-config/pkg-config-data.json | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 83885cd85cb5..4e67b0326326 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -726,11 +726,6 @@
         "openssl"
       ]
     },
-    "orte": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
     "panel": {
       "attrPath": [
         "ncurses"
