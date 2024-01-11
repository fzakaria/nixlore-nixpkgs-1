From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitvcs: 0.18 -> 0.19
Date: Thu, 11 Jan 2024 17:09:53 +0000
Message-ID: <280316.patch.d749fd1f07d8@nixpkgs.nixlore.dev>
In-Reply-To: <280316@nixpkgs.nixlore.dev>
References: <280316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280316/commits/d749fd1f07d81c0706ca4c0a635c0ea109e8ce93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/rabbitvcs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/rabbitvcs/default.nix b/pkgs/applications/version-management/rabbitvcs/default.nix
index 66cd7facc123..dc11a5768a26 100644
--- a/pkgs/applications/version-management/rabbitvcs/default.nix
+++ b/pkgs/applications/version-management/rabbitvcs/default.nix
@@ -2,14 +2,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "rabbitvcs";
-  version = "0.18";
+  version = "0.19";
   namePrefix = "";
 
   src = fetchFromGitHub {
     owner = "rabbitvcs";
     repo = "rabbitvcs";
-    rev = "v${version}";
-    hash = "sha256-gVrdf8vQWAGORZqlTS/axs4U7aZlS8OAgPM3iKgqAtM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8lC9SgtEPnPn0MZCs9IJnbTX0fCJUMlJKOAVgjuj4YA=";
   };
 
   buildInputs = [ gtk3 ];
