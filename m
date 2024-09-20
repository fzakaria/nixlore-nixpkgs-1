From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: pin nix 2.24
Date: Fri, 20 Sep 2024 13:54:45 +0000
Message-ID: <343274.patch.58b379f8c4ad@nixpkgs.nixlore.dev>
In-Reply-To: <343274@nixpkgs.nixlore.dev>
References: <343274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343274/commits/58b379f8c4ad8d1a5123b80916407a73a63ef057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-serve/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 934f492c9454..acff56e8c015 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , bzip2
-, nix
+, nixVersions
 , perl
 , makeWrapper
 , nixosTests
@@ -12,6 +12,7 @@
 let
   rev = "77ffa33d83d2c7c6551c5e420e938e92d72fec24";
   sha256 = "sha256-MJRdVO2pt7wjOu5Hk0eVeNbk5bK5+Uo/Gh9XfO4OlMY=";
+  nix = nixVersions.nix_2_24;
 in
 
 stdenv.mkDerivation {
