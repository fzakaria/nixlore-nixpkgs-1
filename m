From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wash-cli: 0.29.2 -> 0.39.0
Date: Tue, 20 May 2025 07:04:11 +0000
Message-ID: <408974.patch.ece51d454f14@nixpkgs.nixlore.dev>
In-Reply-To: <408974@nixpkgs.nixlore.dev>
References: <408974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408974/commits/ece51d454f14267c3d0cb8d918d83d83d97617bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/wash-cli/0.29.2/0.39.0
---
 pkgs/by-name/wa/wash-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wash-cli/package.nix b/pkgs/by-name/wa/wash-cli/package.nix
index f3e1ff341860..06d743e2b33c 100644
--- a/pkgs/by-name/wa/wash-cli/package.nix
+++ b/pkgs/by-name/wa/wash-cli/package.nix
@@ -20,15 +20,15 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "wash-cli";
-  version = "0.29.2";
+  version = "0.39.0";
 
   src = fetchCrate {
     inherit version pname;
-    hash = "sha256-A66KSDYFbByguhnlzzU5nf8pE3lhnYQjI3h73SKB2Zo=";
+    hash = "sha256-qOxYBhwkcn4g1cUBHuF0AoecpxN4ukgTjBnzVhWtw7A=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-m8NkYqfWRNJn+1Qym1C5ZwKhvXrwFd01TSpVigYwsJ8=";
+  cargoHash = "sha256-dPHzRZh5jBxbPt+1a9wVbsBclAkfrcAXhpZgTw7e4Qo=";
 
   nativeBuildInputs = [ pkg-config ];
 
