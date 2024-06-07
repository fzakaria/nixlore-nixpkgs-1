From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] reduce git diff
Date: Fri, 07 Jun 2024 04:07:11 +0000
Message-ID: <317900.patch.1360d83d3890@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/1360d83d3890cd29de4fb381aa7713c71b2a8572
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 1d21210b8016..379eb3be35a3 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -19,6 +19,7 @@
 , xcbuild
 , darwin
 }:
+
 stdenv.mkDerivation rec {
   pname = "julia";
 
@@ -56,7 +57,6 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
-
   makeFlags = [
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin [
