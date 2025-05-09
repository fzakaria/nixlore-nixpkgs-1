From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspectj: 1.9.22.1 -> 1.9.24
Date: Fri, 09 May 2025 18:10:14 +0000
Message-ID: <405669.patch.41e060f51ba0@nixpkgs.nixlore.dev>
In-Reply-To: <405669@nixpkgs.nixlore.dev>
References: <405669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405669/commits/41e060f51ba0d67bddb754d9bb61b82e2b835065
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspectj/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/aspectj/package.nix b/pkgs/by-name/as/aspectj/package.nix
index 55b9cf5af86c..744ade323008 100644
--- a/pkgs/by-name/as/aspectj/package.nix
+++ b/pkgs/by-name/as/aspectj/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.9.22.1";
+  version = "1.9.24";
   versionSnakeCase = builtins.replaceStrings [ "." ] [ "_" ] version;
 in
 stdenvNoCC.mkDerivation {
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/eclipse/org.aspectj/releases/download/V${versionSnakeCase}/aspectj-${version}.jar";
-    hash = "sha256-NIyYVhJIGXz+vNVoAQzYsDfmOYc4QrRzJGWeQjS4X0U=";
+    hash = "sha256-p+UOtuP8hNymfvmL/SPg99YrhU7m5GDudtLISqL5TWQ=";
   };
 
   dontUnpack = true;
