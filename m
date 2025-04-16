From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/nix-ld: update source repository
Date: Wed, 16 Apr 2025 23:25:10 +0000
Message-ID: <399334.patch.bf35e5f29372@nixpkgs.nixlore.dev>
In-Reply-To: <399334@nixpkgs.nixlore.dev>
References: <399334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399334/commits/bf35e5f293729f17298d213f6b1bbf3d2307422f
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project was transferred from @Mic92 to @nix-community.
---
 nixos/modules/programs/nix-ld.nix  | 2 +-
 pkgs/by-name/ni/nix-ld/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
index 84e17c65db82..e41742ac7e0d 100644
--- a/nixos/modules/programs/nix-ld.nix
+++ b/nixos/modules/programs/nix-ld.nix
@@ -22,7 +22,7 @@ in
 {
   meta.maintainers = [ lib.maintainers.mic92 ];
   options.programs.nix-ld = {
-    enable = lib.mkEnableOption ''nix-ld, Documentation: <https://github.com/Mic92/nix-ld>'';
+    enable = lib.mkEnableOption ''nix-ld, Documentation: <https://github.com/nix-community/nix-ld>'';
     package = lib.mkPackageOption pkgs "nix-ld" { };
     libraries = lib.mkOption {
       type = lib.types.listOf lib.types.package;
diff --git a/pkgs/by-name/ni/nix-ld/package.nix b/pkgs/by-name/ni/nix-ld/package.nix
index b7b517f1976b..8e5463525dc8 100644
--- a/pkgs/by-name/ni/nix-ld/package.nix
+++ b/pkgs/by-name/ni/nix-ld/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
   version = "2.0.3";
 
   src = fetchFromGitHub {
-    owner = "mic92";
+    owner = "nix-community";
     repo = "nix-ld";
     rev = version;
     hash = "sha256-NRkLjdMtVfC6dD1gEbYZWFEtbmC2xfD6ft1IP7l76Vw=";
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Run unpatched dynamic binaries on NixOS";
-    homepage = "https://github.com/Mic92/nix-ld";
+    homepage = "https://github.com/nix-community/nix-ld";
     license = licenses.mit;
     maintainers = with maintainers; [ mic92 ];
     platforms = platforms.linux;
