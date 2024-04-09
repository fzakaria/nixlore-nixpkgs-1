From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] ethercat: enable parallel building
Date: Tue, 09 Apr 2024 22:49:03 +0000
Message-ID: <302959.patch.391bd9e01fad@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/391bd9e01fadff0710373a19c45a2c986413e691
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 3876412f69b0..2bca4a5a2374 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   separateDebugInfo = true;
+  enableParallelBuilding = true;
 
   nativeBuildInputs = [
     autoreconfHook
