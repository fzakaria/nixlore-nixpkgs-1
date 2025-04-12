From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewatch: 1.0.12 -> 1.2.2
Date: Sat, 12 Apr 2025 15:19:30 +0000
Message-ID: <398165.patch.7bfc26898a06@nixpkgs.nixlore.dev>
In-Reply-To: <398165@nixpkgs.nixlore.dev>
References: <398165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398165/commits/7bfc26898a06fa704abf4896e28dee92f98869ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rewatch/package.nix b/pkgs/by-name/re/rewatch/package.nix
index f73eeb2cad16..4f0efe230bda 100644
--- a/pkgs/by-name/re/rewatch/package.nix
+++ b/pkgs/by-name/re/rewatch/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rewatch";
-  version = "1.0.12";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "rescript-lang";
     repo = "rewatch";
     tag = "v${version}";
-    hash = "sha256-UoUL3zeyrs3FdQVyAo0FsuNiPtiITbuNDdEXxWg3yiY=";
+    hash = "sha256-HqgAGqT6D9M32PXWB0OlpxBhGu3xeE/GS/qdZ4qS+xU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-scm2Uv68jN249RH2Fr8ofFjLTOv04wtDKZ5prDl4REU=";
+  cargoHash = "sha256-mhC64l1+gBS7FCkg3s1p1DFf4db177mCzaWCNBCCPYw=";
 
   doCheck = true;
 
