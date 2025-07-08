From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxtune: 5100 -> 5101
Date: Tue, 08 Jul 2025 15:53:36 +0000
Message-ID: <423521.patch.6907e0de8026@nixpkgs.nixlore.dev>
In-Reply-To: <423521@nixpkgs.nixlore.dev>
References: <423521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423521/commits/6907e0de8026402771b3b2c15d95efdb747367ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxtune/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
index af2cc20449e9..7a5d8fb09c8c 100644
--- a/pkgs/by-name/zx/zxtune/package.nix
+++ b/pkgs/by-name/zx/zxtune/package.nix
@@ -48,7 +48,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "zxtune";
-  version = "5100";
+  version = "5101";
 
   outputs = [ "out" ];
 
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     owner = "zxtune";
     repo = "zxtune";
     rev = "r${version}";
-    hash = "sha256-SNHnpLAbiHCo11V090EY/vLH4seoZWpMHMMBLGkr88E=";
+    hash = "sha256-C+1tmQ8cKGpigWDh5p0mqv9B7/Tv8iJ4JVc835Q4y40=";
   };
 
   passthru.updateScript = nix-update-script {
