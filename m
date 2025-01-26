From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-pre-gyp: 1.0.11 -> 2.0.0
Date: Sun, 26 Jan 2025 01:49:52 +0000
Message-ID: <376864.patch.0dd41d3f9542@nixpkgs.nixlore.dev>
In-Reply-To: <376864@nixpkgs.nixlore.dev>
References: <376864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376864/commits/0dd41d3f954232f638dd2c88fd6065c96afae085
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-pre-gyp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-pre-gyp/package.nix b/pkgs/by-name/no/node-pre-gyp/package.nix
index dcfb5542fabd..3e570fa323de 100644
--- a/pkgs/by-name/no/node-pre-gyp/package.nix
+++ b/pkgs/by-name/no/node-pre-gyp/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "node-pre-gyp";
-  version = "1.0.11";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "mapbox";
     repo = "node-pre-gyp";
     tag = "v${version}";
-    hash = "sha256-O0PLEy2bEIrypaC+WyQJI5kfkqBBps029CujBKkzZ6o=";
+    hash = "sha256-i7iBy+X9zBKrrbIwVa61y9cbmHJmqeacXrZk+XGRok8=";
   };
 
-  npmDepsHash = "sha256-pZEnyovFp+wOz7D73JpNfEsVNkukPe9sGt1oIO8Tvnc=";
+  npmDepsHash = "sha256-0Xa5bByTskrQ8v2O1FUxtQzRb1ZEV0TvUhe8hh05QHI=";
 
   dontNpmBuild = true;
 
