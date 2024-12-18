From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] immich: 1.122.3 -> 1.123.0
Date: Wed, 18 Dec 2024 21:44:31 +0000
Message-ID: <366341.patch.6a4c2a71b686@nixpkgs.nixlore.dev>
In-Reply-To: <366341@nixpkgs.nixlore.dev>
References: <366341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366341/commits/6a4c2a71b6869b227390bd0225d09d801fb608cb
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v1.122.3...v1.123.0

Changelog: https://github.com/immich-app/immich/releases/tag/v1.123.0
(cherry picked from commit ceaedafdcb9cb3ffcaa34b3db2705fae0f28e840)
---
 pkgs/by-name/im/immich/package.nix  |  5 +++--
 pkgs/by-name/im/immich/sources.json | 24 ++++++++++++------------
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 11561c25b4da..209cb2766612 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -84,7 +84,7 @@ let
   src = fetchFromGitHub {
     owner = "immich-app";
     repo = "immich";
-    rev = "v${version}";
+    tag = "v${version}";
     inherit (sources) hash;
   };
 
@@ -135,7 +135,7 @@ let
     src = fetchFromGitHub {
       owner = "nodejs";
       repo = "node-addon-api";
-      rev = "v${version}";
+      tag = "v${version}";
       hash = "sha256-k3v8lK7uaEJvcaj1sucTjFZ6+i5A6w/0Uj9rYlPhjCE=";
     };
     installPhase = ''
@@ -245,6 +245,7 @@ buildNpmPackage' {
   };
 
   meta = {
+    changelog = "https://github.com/immich-app/immich/releases/tag/${src.tag}";
     description = "Self-hosted photo and video backup solution";
     homepage = "https://immich.app/";
     license = with lib.licenses; [
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index 61baf35adda7..e21f0c0c1cb7 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,26 +1,26 @@
 {
-  "version": "1.122.3",
-  "hash": "sha256-qGTjhRvv3162D6kPa+Rv9yK/n2LfmbaFYl/9Ls2j9WM=",
+  "version": "1.123.0",
+  "hash": "sha256-qzNujf8zRtml57EmyPu0qY0dbswcLhPSHOuGRkSXtVY=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-F4gK8ZnvizhM2cVHge417COcXg6VlazpC7hTD7iKLTY=",
-      "version": "2.2.36"
+      "npmDepsHash": "sha256-L94vKYmNWO3IcJh+ZtJ2EBz6h3G9jeyqyw44tto8bQ0=",
+      "version": "2.2.37"
     },
     "server": {
-      "npmDepsHash": "sha256-Thcb0EgQpoER0KpXRwbJ3t6TaBebzlDL9I6HXBfdWJI=",
-      "version": "1.122.3"
+      "npmDepsHash": "sha256-JUFeaaT4uqyff48nDMrlvC8maU+BjwNU3xcOOR1f8F4=",
+      "version": "1.123.0"
     },
     "web": {
-      "npmDepsHash": "sha256-S2pNfuvV9iYXSQSstNUdsc6XaUvYRD1xLpUGAOV8hyU=",
-      "version": "1.122.3"
+      "npmDepsHash": "sha256-eq+VJVBZGVoMgAjdp/F+bu24cHSneAoTWpeft59Gig8=",
+      "version": "1.123.0"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-GtqS59I+By1u6WcR+lDj2HKXVwh7jw5/N6MRdUctlaM=",
-      "version": "1.122.3"
+      "npmDepsHash": "sha256-n5B0fKRhDTrobT7SGUAMqsWSkHW4pEYRVzlMqAyfJwk=",
+      "version": "1.123.0"
     },
     "geonames": {
-      "timestamp": "20241215052013",
-      "hash": "sha256-Gv85Y5KAkeqNU8iMMKwepI5o14Z0s5aQbLJVxhtjY14="
+      "timestamp": "20241217171200",
+      "hash": "sha256-A21TooXLWSmCW4NaYq+2juaNlAmzTT76ZwtF5NcJcLU="
     }
   }
 }
