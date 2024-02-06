From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitvcs: 0.18 -> 0.19
Date: Tue, 06 Feb 2024 01:05:00 +0000
Message-ID: <286602.patch.36ed5ebe379f@nixpkgs.nixlore.dev>
In-Reply-To: <286602@nixpkgs.nixlore.dev>
References: <286602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286602/commits/36ed5ebe379f14cc76f3b77464fee37079b71591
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
