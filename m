From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photofield: 0.17.1 -> 0.18.0
Date: Tue, 04 Mar 2025 18:00:38 +0000
Message-ID: <387056.patch.7398b0d38ddc@nixpkgs.nixlore.dev>
In-Reply-To: <387056@nixpkgs.nixlore.dev>
References: <387056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387056/commits/7398b0d38ddc7afab69c3abd09fbfb6b1fd36664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photofield/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/photofield/package.nix b/pkgs/by-name/ph/photofield/package.nix
index fbafa8a010ce..89e6f736a75f 100644
--- a/pkgs/by-name/ph/photofield/package.nix
+++ b/pkgs/by-name/ph/photofield/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "0.17.1";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "SmilyOrg";
     repo = "photofield";
     tag = "v${version}";
-    hash = "sha256-leCXj8vETlrU1fwTqLcjcCGvhWWC1ESjpNDWSytAq4s=";
+    hash = "sha256-ZPEkvh+wVudDz7h+5V8I90myyi4ksTU5B5ffI7DrCL0=";
   };
 
   webui = buildNpmPackage {
@@ -40,7 +40,7 @@ buildGo122Module {
   pname = "photofield";
   inherit version src;
 
-  vendorHash = "sha256-eN9syG9/QUA8yut3LaeIb+xlaNUvRAFspyqcCHv6oSA=";
+  vendorHash = "sha256-m0RJgwDO+IcMCbtq2WZixMzZWtglHM6wpoPKOEU0CCw=";
 
   preBuild = ''
     cp -r ${webui}/share/photofield-ui ui/dist
