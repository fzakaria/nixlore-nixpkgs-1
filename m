From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] iwe: 0.0.26 -> 0.0.27
Date: Sat, 08 Mar 2025 01:19:20 +0000
Message-ID: <388105.patch.30bb7be7c67b@nixpkgs.nixlore.dev>
In-Reply-To: <388105@nixpkgs.nixlore.dev>
References: <388105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388105/commits/30bb7be7c67b5fab4dd5243dde5f113a12a93e22
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iwe-org/iwe/compare/refs/tags/iwe-v0.0.26...iwe-v0.0.27
---
 pkgs/by-name/iw/iwe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index 4a9c2039a3f2..5241298af920 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -7,17 +7,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwe";
-  version = "0.0.26";
+  version = "0.0.27";
 
   src = fetchFromGitHub {
     owner = "iwe-org";
     repo = "iwe";
     tag = "iwe-v${finalAttrs.version}";
-    hash = "sha256-z/IFj98B5IsUcx0shearkdynGUMvzZBz2jJ9WUJkhXM=";
+    hash = "sha256-4qKZnJa7rBMReWJO7iutp9SOKKL5BrxbZQySdogD03s=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ODaU94ZJBlGCUXWihb6BWPvefrRvwAs8ARjIf020zZM=";
+  cargoHash = "sha256-pakgzQ268WNjIM0ykKm9s3x0uCj4Z+H3/c9+2hWjx10=";
 
   cargoBuildFlags = [
     "--package=iwe"
