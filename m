From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meilisearch: 1.11.3 -> 1.14.0
Date: Mon, 14 Apr 2025 09:28:19 +0000
Message-ID: <398526.patch.3f1f8de18a9d@nixpkgs.nixlore.dev>
In-Reply-To: <398526@nixpkgs.nixlore.dev>
References: <398526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398526/commits/3f1f8de18a9d4d7fbf01cdbc9cbf22705fef90b4
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meilisearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 1dbb5c1c0420..7336f922581b 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "1.11.3";
+  version = "1.14.0";
 in
 rustPlatform.buildRustPackage {
   pname = "meilisearch";
@@ -17,13 +17,13 @@ rustPlatform.buildRustPackage {
     owner = "meilisearch";
     repo = "meiliSearch";
     tag = "v${version}";
-    hash = "sha256-CVofke9tOGeDEhRHEt6EYwT52eeAYNqlEd9zPpmXQ2U=";
+    hash = "sha256-nPOhiJJbZCr9PBlR6bsZ9trSn/2XCI2O+nXeYbZEQpU=";
   };
 
   cargoBuildFlags = [ "--package=meilisearch" ];
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-cEJTokDJQuc9Le5+3ObMDNJmEhWEb+Qh0TV9xZkD9D8=";
+  cargoHash = "sha256-8fcOXAzheG9xm1v7uD3T+6oc/dD4cjtu3zzBBh2EkcE=";
 
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;
