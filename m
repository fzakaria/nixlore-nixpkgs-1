From: "Unidealistic Raccoon" <me@ursuslotor.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.33.0 -> 1.34.2
Date: Fri, 12 Jan 2024 14:02:43 +0000
Message-ID: <280506.patch.b5d90c0c36e0@nixpkgs.nixlore.dev>
In-Reply-To: <280506@nixpkgs.nixlore.dev>
References: <280506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280506/commits/b5d90c0c36e04e83667b6be3c52921b49924684f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/valos/Komikku/-/compare/v1.33.0...v1.34.2

Changelog: https://gitlab.com/valos/Komikku/-/releases/v1.34.2
---
 pkgs/applications/graphics/komikku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index bbce1b15a19a..88dd3688834b 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -19,7 +19,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.33.0";
+  version = "1.34.2";
 
   format = "other";
 
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "valos";
     repo = "Komikku";
     rev = "v${version}";
-    hash = "sha256-59RkynW02gxVPz48diC1Th+vtru+oHMeuArfdA2a1IU=";
+    hash = "sha256-GnbLN17UmXWPJBl2ymJw0wX74JcPm0/6ViLCAM8flRA=";
   };
 
   nativeBuildInputs = [
