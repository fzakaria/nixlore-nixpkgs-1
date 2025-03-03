From: "Louis FRULEUX" <louis.fruleux1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: update cargo-insta => 1.42.2
Date: Mon, 03 Mar 2025 10:24:51 +0000
Message-ID: <386667.patch.2842f5254f6d@nixpkgs.nixlore.dev>
In-Reply-To: <386667@nixpkgs.nixlore.dev>
References: <386667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386667/commits/2842f5254f6d4301c186806f2c4dba003623176f
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo-sha was missing from last MR
---
 pkgs/by-name/ca/cargo-insta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-insta/package.nix b/pkgs/by-name/ca/cargo-insta/package.nix
index 0dd1d589027b..1d90305af64f 100644
--- a/pkgs/by-name/ca/cargo-insta/package.nix
+++ b/pkgs/by-name/ca/cargo-insta/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
 
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-bRxtkuNtCelcYJkWPMl8xkMuGcbGCxvdz5cCzPUk44k=";
+  cargoHash = "sha256-Vx26ArAcsW0NNVNZa4M5hqz/sm1gecrun/bbRWMu07Q=";
 
   checkFlags = [
   # Depends on `rustfmt` and does not matter for packaging.
