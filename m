From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] raze: remove CMAKE_BUILD_TYPE from cmakeFlags
Date: Fri, 23 Aug 2024 20:04:45 +0000
Message-ID: <336854.patch.07654aeb3677@nixpkgs.nixlore.dev>
In-Reply-To: <336854@nixpkgs.nixlore.dev>
References: <336854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336854/commits/07654aeb367723490443858e33bfc698936cbc83
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raze/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/raze/package.nix b/pkgs/by-name/ra/raze/package.nix
index 8739aa1108a1..e761cdce6e7c 100644
--- a/pkgs/by-name/ra/raze/package.nix
+++ b/pkgs/by-name/ra/raze/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeBool "DYN_GTK" false)
     (lib.cmakeBool "DYN_OPENAL" false)
   ];
