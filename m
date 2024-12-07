From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: 1.0.20 -> 1.1.2
Date: Sat, 07 Dec 2024 19:39:09 +0000
Message-ID: <362914.patch.b2ad492e00e5@nixpkgs.nixlore.dev>
In-Reply-To: <362914@nixpkgs.nixlore.dev>
References: <362914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362914/commits/b2ad492e00e5af6ee1013fe0a2a70da241a8ffc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 229414b14f68..27c2a452f71c 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -8,7 +8,7 @@
 , committed
 }:
 let
-  version = "1.0.20";
+  version = "1.1.2";
 in
 rustPlatform.buildRustPackage {
   pname = "committed";
@@ -18,9 +18,9 @@ rustPlatform.buildRustPackage {
     owner = "crate-ci";
     repo = "committed";
     rev = "refs/tags/v${version}";
-    hash = "sha256-HqZYxV2YjnK7Q3A7B6yVFXME0oc3DZ4RfMkDGa2IQxA=";
+    hash = "sha256-dBNtzKqaaqJrKMNwamUY0DO9VCVqDyf45lT82nOn8UM=";
   };
-  cargoHash = "sha256-AmAEGVWq6KxLtiHDGIFVcoP1Wck8z+P9mnDy0SSSJNM=";
+  cargoHash = "sha256-F+6pTxgr/I3DcDGZsfDjLe0+5wj9Mu7nqghyOzSWlvc=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
