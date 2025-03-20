From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-twirp_php: 0.12.0 -> 0.13.0
Date: Thu, 20 Mar 2025 22:23:51 +0000
Message-ID: <391686.patch.2039a03cc4b7@nixpkgs.nixlore.dev>
In-Reply-To: <391686@nixpkgs.nixlore.dev>
References: <391686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391686/commits/2039a03cc4b7e4e4f8268a41c32024ebd5f70df8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-twirp_php/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix b/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
index 7fb1401a37aa..db77baa2df36 100644
--- a/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "protoc-gen-twirp_php";
-  version = "0.12.0";
+  version = "0.13.0";
 
   # fetchFromGitHub currently not possible, because go.mod and go.sum are export-ignored
   src = fetchgit {
     url = "https://github.com/twirphp/twirp.git";
     rev = "v${version}";
-    hash = "sha256-GDDycFWGrNXWdWNjGhb+W6kImF1nqVVH+dJ8VjYQ2MQ=";
+    hash = "sha256-Yn1oR69cHu/Q2HDRGzDNZ7RrTkNcwu4eFIrJFbmdhG0=";
   };
 
-  vendorHash = "sha256-ErTXIbPKAFm8jBYRPuWSaCFbTS+5MPyto9edixbTR7E=";
+  vendorHash = "sha256-OjOHHXGWFX1K7berkc8vPXegdlr1QFFMPhRd0D5bK00=";
 
   subPackages = [ "protoc-gen-twirp_php" ];
 
