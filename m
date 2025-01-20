From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wofi-power-menu: 0.2.5 -> 0.2.6
Date: Mon, 20 Jan 2025 07:43:45 +0000
Message-ID: <375270.patch.363470919ed4@nixpkgs.nixlore.dev>
In-Reply-To: <375270@nixpkgs.nixlore.dev>
References: <375270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375270/commits/363470919ed424ecb193c4d87e8be54a5f7f0a3d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wofi-power-menu/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wo/wofi-power-menu/package.nix b/pkgs/by-name/wo/wofi-power-menu/package.nix
index a792ca678e4c..5f940441ed88 100644
--- a/pkgs/by-name/wo/wofi-power-menu/package.nix
+++ b/pkgs/by-name/wo/wofi-power-menu/package.nix
@@ -10,20 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wofi-power-menu";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "szaffarano";
     repo = "wofi-power-menu";
     tag = "v${version}";
-    hash = "sha256-V1aN8jkWmZz+ynVzZlDE/WYSBnt8XpPEb6NImd6OA4g=";
+    hash = "sha256-UDDDtI6wnx64KG+1/S6bYTc1xi1vOFuZOmRCLK2Yzew=";
   };
 
-  cargoHash = "sha256-KWpPyuI963v4D5uLUBNoLWU29lM1PD46uSR1LAUI+Es=";
-
-  postPatch = ''
-    sed -i 's/^version = .*/version = "${version}"/' Cargo.toml
-  '';
+  cargoHash = "sha256-NNlUV9hMIOXxYnCx5/njqQSEE5xIkbPRhTMet4oNJt0=";
 
   nativeBuildInputs = [ makeWrapper ];
 
