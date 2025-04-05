From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelephense: 1.14.1 -> 1.14.4
Date: Sat, 05 Apr 2025 12:50:55 +0000
Message-ID: <396326.patch.4b790277d7ff@nixpkgs.nixlore.dev>
In-Reply-To: <396326@nixpkgs.nixlore.dev>
References: <396326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396326/commits/4b790277d7ff2b3ea6025776323b66ec6dd7c3d3
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/bmewburn/vscode-intelephense/releases/tag/v1.14.4
---
 pkgs/by-name/in/intelephense/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intelephense/package.nix b/pkgs/by-name/in/intelephense/package.nix
index 1425ee0140c1..6e9264f214eb 100644
--- a/pkgs/by-name/in/intelephense/package.nix
+++ b/pkgs/by-name/in/intelephense/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 let
-  version = "1.14.1";
+  version = "1.14.4";
 in
 buildNpmPackage {
   pname = "intelephense";
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   src = fetchurl {
     url = "https://registry.npmjs.org/intelephense/-/intelephense-${version}.tgz";
-    hash = "sha256-6TT8RYg6l6Vcua0t5Mn+N/t5FehmY9nOxYAgvSFOre8=";
+    hash = "sha256-vFXwkFPmgEbB2RtB0lxT6UaZMxaWXh+3BHCL9+1rRjk=";
   };
 
   postPatch = ''
