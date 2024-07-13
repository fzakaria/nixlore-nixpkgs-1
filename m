From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libserdes: 7.6.1 -> 7.5.5
Date: Sat, 13 Jul 2024 11:55:57 +0000
Message-ID: <326797.patch.da76085ca495@nixpkgs.nixlore.dev>
In-Reply-To: <326797@nixpkgs.nixlore.dev>
References: <326797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326797/commits/da76085ca4955bc11b7b6220bb32303f59ba1279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libserdes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
index 11d10ff64d7c..a90b5d01d6f5 100644
--- a/pkgs/development/libraries/libserdes/default.nix
+++ b/pkgs/development/libraries/libserdes/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libserdes";
-  version = "7.6.1";
+  version = "7.5.5";
 
   src = fetchFromGitHub {
     owner = "confluentinc";
