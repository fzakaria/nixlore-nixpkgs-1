From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mitra: update description for test disable
Date: Mon, 09 Dec 2024 00:53:32 +0000
Message-ID: <363426.patch.35f71bb03c75@nixpkgs.nixlore.dev>
In-Reply-To: <363426@nixpkgs.nixlore.dev>
References: <363426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363426/commits/35f71bb03c753917d3dcde8add5754c669538c12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index a634c0ac8788..f7104a391efa 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-LEqrR5+20up23/lqSj5Ruqch5tnKEhAeMBQZ+nSDeZM=";
 
-  # MEMO: mitra v3.11.0 tests failed with cargo option, "--offline"
+  # require running database
   doCheck = false;
 
   RUSTFLAGS = [
