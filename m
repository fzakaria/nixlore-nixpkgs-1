From: "LordGrimmauld" <soeren@benjos.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaymux: 1.0 -> 1.1
Date: Tue, 02 Apr 2024 19:31:56 +0000
Message-ID: <301031.patch.d1704689fbcc@nixpkgs.nixlore.dev>
In-Reply-To: <301031@nixpkgs.nixlore.dev>
References: <301031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301031/commits/d1704689fbcc3faac9b7f0c5e0012e581c3a6b67
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaymux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
index eb2064e448a6..dfe928d84520 100644
--- a/pkgs/by-name/sw/swaymux/package.nix
+++ b/pkgs/by-name/sw/swaymux/package.nix
@@ -6,7 +6,7 @@
 , stdenv
 }:
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0";
+  version = "1.1";
   pname = "swaymux";
 
   src = fetchFromGitea {
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "git.grimmauld.de";
     owner = "Grimmauld";
     repo = "swaymux";
-    hash = "sha256-M85pqfYnYeVPTZXKtjg/ks5LUl3u2onG9Nfn8Xs+BSA=";
+    hash = "sha256-OMJ9wKNuvD1Z9KV7Bp7aIA5gWbBl9PmTdGcGegE0vqM=";
   };
 
   buildInputs = [ qt6.qtwayland nlohmann_json qt6.qtbase];
