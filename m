From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: 1.1.5 -> 1.1.7
Date: Tue, 10 Jun 2025 08:33:54 +0000
Message-ID: <415522.patch.51455d42d158@nixpkgs.nixlore.dev>
In-Reply-To: <415522@nixpkgs.nixlore.dev>
References: <415522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415522/commits/51455d42d158255b4a986ebea9feab2baf665279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 8cde17a8e4f3..853dcfff256b 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -9,7 +9,7 @@
   libz,
 }:
 let
-  version = "1.1.5";
+  version = "1.1.7";
 in
 rustPlatform.buildRustPackage {
   pname = "committed";
@@ -19,11 +19,11 @@ rustPlatform.buildRustPackage {
     owner = "crate-ci";
     repo = "committed";
     tag = "v${version}";
-    hash = "sha256-puv64/btSEkxGNhGGkh2A08gI+EIHWjC+s+QQDKj/ZQ=";
+    hash = "sha256-8Np7kSLSoZCytQ9RN+kRzUlQa8Lj9F70hbbYNfdgQKI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-fW3TqI26xggUKfzI11YCO8bpotd3aO6pdu1CHhtiShs=";
+  cargoHash = "sha256-gmB2NXxoD9xc24avjWyEFihVVZN1rPggOGwXz/gaZ1c=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     # Until upstream bumps the libz-sys dependency to >= 1.1.15 the build fails on unstable
