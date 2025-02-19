From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surrealdb: fix build
Date: Wed, 19 Feb 2025 15:20:23 +0000
Message-ID: <383406.patch.45b7d954deee@nixpkgs.nixlore.dev>
In-Reply-To: <383406@nixpkgs.nixlore.dev>
References: <383406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383406/commits/45b7d954deeea5df915c07e80c2963d2afa2db08
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #383379

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/su/surrealdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index e9e40d9c0922..b18bfec4f9b7 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-OXcQsDCiT3seMQhyKEKfC8pcd4MXwbql5+ZDGGkhPMI=";
+  cargoHash = "sha256-Y2KtlFmN/Lp33GEe3RP4zFzmld3vYnKA6T4+YIgbFBE=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
