From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 114.0.5282.102 -> 115.0.5322.77
Date: Sun, 15 Dec 2024 18:23:27 +0000
Message-ID: <365410.patch.bd13c947f92d@nixpkgs.nixlore.dev>
In-Reply-To: <365410@nixpkgs.nixlore.dev>
References: <365410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365410/commits/bd13c947f92d2e20953af22c3b65fb3cc0225e86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a4968884a2471d87096052554f1c16bf2bbe941)
---
 pkgs/by-name/op/opera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
index a6f2cf3d4f08..134eae9c74b8 100644
--- a/pkgs/by-name/op/opera/package.nix
+++ b/pkgs/by-name/op/opera/package.nix
@@ -51,11 +51,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "opera";
-  version = "114.0.5282.102";
+  version = "115.0.5322.77";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-PBbozIdA+cfEzGIyL1P+25FZtrnd7ldctOtZYomKd/8=";
+    hash = "sha256-mMXwshT15+5R2/jCSAutO4UVFGAV2Enc4IjvUeqyCCU=";
   };
 
   unpackPhase = "dpkg-deb -x $src .";
