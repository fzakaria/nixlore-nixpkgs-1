From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: unstable-2023-12-31 -> unstable-2024-03-19
Date: Thu, 28 Mar 2024 09:28:48 +0000
Message-ID: <299703.patch.3173aeefe5c5@nixpkgs.nixlore.dev>
In-Reply-To: <299703@nixpkgs.nixlore.dev>
References: <299703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299703/commits/3173aeefe5c52a79722e125a0d441251ba099381
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/home-manager/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index fb196eefb256..886200b3b814 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -16,14 +16,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-manager";
-  version = "unstable-2023-12-31";
+  version = "unstable-2024-03-19";
 
   src = fetchFromGitHub {
     name = "home-manager-source";
     owner = "nix-community";
     repo = "home-manager";
-    rev = "2e8634c252890cb38c60ab996af04926537cbc27";
-    hash = "sha256-oYMwbObpWheGeeNWY1LjO/+omrbAWDNdyzNDxTr2jo8=";
+    rev = "f33900124c23c4eca5831b9b5eb32ea5894375ce";
+    hash = "sha256-s9Hi4RHhc6yut4EcYD50sZWRDKsugBJHSbON8KFwoTw=";
   };
 
   nativeBuildInputs = [
@@ -74,6 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.updateScript = unstableGitUpdater {
     url = "https://github.com/nix-community/home-manager/";
+    branch = "release-23.11";
   };
 
   meta = {
