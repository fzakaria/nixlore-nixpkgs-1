From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.23.0pre20240526_7de033d6 -> 2.23.0pre20240617_e0b46917
Date: Mon, 17 Jun 2024 18:05:11 +0000
Message-ID: <320585.patch.5ca5af5fcba3@nixpkgs.nixlore.dev>
In-Reply-To: <320585@nixpkgs.nixlore.dev>
References: <320585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320585/commits/5ca5af5fcba3c18a958921374358f9d6f70f915b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Changes: https://github.com/NixOS/nix/compare/7de033d6...e0b46917
---
 pkgs/tools/package-management/nix/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 1eeecab4e7ec..feba83b774a6 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -4,7 +4,6 @@
 , boehmgc
 , callPackage
 , fetchFromGitHub
-, fetchpatch
 , fetchpatch2
 , runCommand
 , Security
@@ -178,12 +177,12 @@ in lib.makeExtensible (self: ({
 
   git = common rec {
     version = "2.23.0";
-    suffix = "pre20240526_${lib.substring 0 8 src.rev}";
+    suffix = "pre20240617_${lib.substring 0 8 src.rev}";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "7de033d63fbcf97aad164e131ae3a85e5dcebce7";
-      hash = "sha256-LtsyUsVpr9sM0n1L7MeTw8/6wGtGeXFvKAbPR5lqN8Q=";
+      rev = "e0b46917540010da07598bdc6a2d110720d5799d";
+      hash = "sha256-/5vDUvQXic3wZgaJWgok03+45Why/f4oyRPBpk0GryM=";
     };
     self_attribute_name = "git";
   };
