From: "deekahy" <lennart.diego.kahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copycat: 001 -> 002
Date: Sun, 27 Oct 2024 21:24:57 +0000
Message-ID: <351753.patch.557abf7321d9@nixpkgs.nixlore.dev>
In-Reply-To: <351753@nixpkgs.nixlore.dev>
References: <351753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351753/commits/557abf7321d9925aae2f64d3e9e95a8e931362b7
X-GitHub-Login: DeeKahy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copycat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/copycat/package.nix b/pkgs/by-name/co/copycat/package.nix
index 125a49f42836..2fc4fb8fd31b 100644
--- a/pkgs/by-name/co/copycat/package.nix
+++ b/pkgs/by-name/co/copycat/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ccat";
-  version = "001";
+  version = "002";
 
   src = fetchFromGitHub {
     owner = "DeeKahy";
     repo = "CopyCat";
     rev = "refs/tags/${version}";
-    hash = "sha256-zllxQifRMNEMa3RO5WKrwGAUf1xQg6YrQBzIHzy43F0=";
+    hash = "sha256-0pqC6fxuvqOPuO10Em63tFguc3VJNnniPCHM6TcFDN0=";
   };
 
-  cargoHash = "sha256-LYVhvq5l+PCZXW+elWi3zZFxLekgPn+plo4dybbLK9g=";
+  cargoHash = "sha256-oNX1MUpOjRG02FHOU7zpktLAYKu/1+R2d96jC/VA0co=";
 
   buildInputs = lib.optionals (stdenv.isDarwin) [
     darwin.apple_sdk_11_0.frameworks.AppKit
