From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.mapping: Propagate gdal input to runtime
Date: Sun, 11 May 2025 23:53:30 +0000
Message-ID: <406300.patch.b04406805ef6@nixpkgs.nixlore.dev>
In-Reply-To: <406300@nixpkgs.nixlore.dev>
References: <406300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406300/commits/b04406805ef6fa3894ede8cc7e0ba8c0223032b1
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/mapping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/octave-modules/mapping/default.nix b/pkgs/development/octave-modules/mapping/default.nix
index 0e80cd89eb02..490841816bc2 100644
--- a/pkgs/development/octave-modules/mapping/default.nix
+++ b/pkgs/development/octave-modules/mapping/default.nix
@@ -16,7 +16,7 @@ buildOctavePackage rec {
     sha256 = "sha256-IYiyRjnHCHhAFy5gR/dcuKWY11gSCubggQzmMAqGmhs=";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     gdal
   ];
 
