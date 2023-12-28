From: "Unidealistic Raccoon" <me@ursuslotor.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.32.0 -> 1.33.0
Date: Thu, 28 Dec 2023 17:55:04 +0000
Message-ID: <277379.patch.97ffd1929254@nixpkgs.nixlore.dev>
In-Reply-To: <277379@nixpkgs.nixlore.dev>
References: <277379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277379/commits/97ffd19292541d870ac2a1064e91777a7dde4ec1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/valos/Komikku/-/compare/v1.32.0...v1.33.0

Changelog: https://gitlab.com/valos/Komikku/-/releases/v1.33.0
---
 pkgs/applications/graphics/komikku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index d0151aa5aa0c..bbce1b15a19a 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -19,7 +19,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.32.0";
+  version = "1.33.0";
 
   format = "other";
 
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "valos";
     repo = "Komikku";
     rev = "v${version}";
-    hash = "sha256-aF7EByUQ6CO+rXfGz4ivU18N5sh0X8nGgJT94dCuN8c=";
+    hash = "sha256-59RkynW02gxVPz48diC1Th+vtru+oHMeuArfdA2a1IU=";
   };
 
   nativeBuildInputs = [
