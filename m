From: "Ailsa Sun" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stract: init at version 0-unstable-2024-09-14
Date: Sun, 22 Sep 2024 21:42:10 +0000
Message-ID: <343811.patch.8a359b2b27f0@nixpkgs.nixlore.dev>
In-Reply-To: <343811@nixpkgs.nixlore.dev>
References: <343811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343811/commits/8a359b2b27f0dd9c9397a8c601232ade21649d00
X-GitHub-Login: ailsa-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stract/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index 56587105f050..ac809562dd9f 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -5,7 +5,6 @@
   pkg-config,
   openssl,
   curl,
-  fetchurl,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-7Skbeeev/xBAhlcyOsYpDJB9LnZpT66D0Fu1I/jIBso=";
 
-  cargoDepsName = pname;
+  cargoDepsName = "stract";
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
