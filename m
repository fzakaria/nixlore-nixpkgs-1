From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jamulus: 3.10.0 -> 3.11.0
Date: Fri, 06 Dec 2024 15:37:32 +0000
Message-ID: <362464.patch.a164ceb7f37b@nixpkgs.nixlore.dev>
In-Reply-To: <362464@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464/commits/a164ceb7f37b42476879795aef86bc3d1afbf5b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jamulus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
index 1fd14bf67191..9dc1807fec5a 100644
--- a/pkgs/applications/audio/jamulus/default.nix
+++ b/pkgs/applications/audio/jamulus/default.nix
@@ -8,13 +8,13 @@
 }:
 mkDerivation rec {
   pname = "jamulus";
-  version = "3.10.0";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "jamulussoftware";
     repo = "jamulus";
     tag = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-uqBre1Hcdmmifm/gii3MlP9LiAovQVsAaPZTmVm1nnM=";
+    hash = "sha256-YxXSSVm3n96YzE51cXpWf4z2nQBSguvcEp/kU0a6iBA=";
   };
 
   nativeBuildInputs = [
