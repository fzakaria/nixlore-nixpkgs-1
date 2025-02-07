From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: 13.29.3 -> 13.30.0 Changelog: https://github.com/firebase/firebase-tools/releases/tag/v13.30.0 Diff: https://github.com/firebase/firebase-tools/compare/v13.29.3...v13.30.0
Date: Fri, 07 Feb 2025 11:21:46 +0000
Message-ID: <380054.patch.416b239a1706@nixpkgs.nixlore.dev>
In-Reply-To: <380054@nixpkgs.nixlore.dev>
References: <380054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380054/commits/416b239a170698d7e931460de88d948aa32d9308
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index 2b0f99cce68f..75d082fd84f5 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage rec {
   pname = "firebase-tools";
-  version = "13.29.3";
+  version = "13.30.0";
 
   src = fetchFromGitHub {
     owner = "firebase";
     repo = "firebase-tools";
     tag = "v${version}";
-    hash = "sha256-ZY4hbo84qdvBGOpGWKKWR3bHHTP2+Poa1od7FCy9uSE=";
+    hash = "sha256-QeFkZJAdXs9+buE1qQqKZkEh9LYTlR1IQiueLx3rUbs=";
   };
 
-  npmDepsHash = "sha256-UqrTyK5IOK4N6z1UfApqzGCHj0H1/FujWdgJPrQoNxQ=";
+  npmDepsHash = "sha256-IIYHtePMsgh3WfuspYaQEGMYnn9KrAg0pE39mlhldO8=";
 
   postPatch = ''
     ln -s npm-shrinkwrap.json package-lock.json
