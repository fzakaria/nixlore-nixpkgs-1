From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sink-rotate: 2.2.0 -> 2.3.0
Date: Thu, 22 May 2025 13:46:30 +0000
Message-ID: <409770.patch.65d9a3f851f8@nixpkgs.nixlore.dev>
In-Reply-To: <409770@nixpkgs.nixlore.dev>
References: <409770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409770/commits/65d9a3f851f898b959adfcfcc2144af96488e9f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sink-rotate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
index 02d8f7e26cf0..33e2af48f91d 100644
--- a/pkgs/by-name/si/sink-rotate/package.nix
+++ b/pkgs/by-name/si/sink-rotate/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
 }:
 let
-  version = "2.2.0";
+  version = "2.3.0";
 in
 rustPlatform.buildRustPackage {
   pname = "sink-rotate";
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage {
     owner = "mightyiam";
     repo = "sink-rotate";
     rev = "v${version}";
-    hash = "sha256-ZHbisG9pdctkwfD1S3kxMZhBqPw0Ni5Q9qQG4RssnSw=";
+    hash = "sha256-gGmnji7KqmCxUaeXOGMnHMI6b8AJ6Np+xVjibqgGSKM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-OYFRiPAhiGbA7aNy3c4I0Tc39BNmFuP68YoBviMfbak=";
+  cargoHash = "sha256-7/EyDBWANoL5m9mx93LKMKD8hgcc3VgvrcLD6oTBXN8=";
 
   nativeBuildInputs = [ makeWrapper ];
 
