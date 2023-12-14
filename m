From: "Jonas Buse" <jonas.buse@mybits.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: 0.33.6 -> 0.33.11
Date: Thu, 14 Dec 2023 14:16:25 +0000
Message-ID: <274231.patch.0715b4597068@nixpkgs.nixlore.dev>
In-Reply-To: <274231@nixpkgs.nixlore.dev>
References: <274231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274231/commits/0715b45970687283441d972aab6aff808b62858c
X-GitHub-Login: Pyxels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tilt/assets.nix  | 2 +-
 pkgs/applications/networking/cluster/tilt/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tilt/assets.nix b/pkgs/applications/networking/cluster/tilt/assets.nix
index 6bc70de3213f..d266959c8039 100644
--- a/pkgs/applications/networking/cluster/tilt/assets.nix
+++ b/pkgs/applications/networking/cluster/tilt/assets.nix
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation rec {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/web/yarn.lock";
-    hash = "sha256-0JpoAQKRmU7P1bzYNR/vqtPjOOSw8wSlNjXl2f6uBrw=";
+    hash = "sha256-3bCsvZy1dlnSYxhBWrPzCQMUkvpkWy7HGoYJS9uLrA4=";
   };
 
   configurePhase = ''
diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 819d3dbc5095..126d5a668b06 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,13 +5,13 @@ let args = rec {
       /* Do not use "dev" as a version. If you do, Tilt will consider itself
         running in development environment and try to serve assets from the
         source tree, which is not there once build completes.  */
-      version = "0.33.10";
+      version = "0.33.11";
 
       src = fetchFromGitHub {
         owner = "tilt-dev";
         repo = "tilt";
         rev = "v${version}";
-        hash = "sha256-LPb2tC3xIGhjiLYkTU+NBIUoqiicO2ORM6Nt1eTnwQs=";
+        hash = "sha256-Am91OIBJ9PwkCWtI40kt5B2ua2qZ8NPCXTvHkprvcZM=";
       };
     };
 
