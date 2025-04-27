From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] opera: 117.0.5408.32 -> 117.0.5408.93
Date: Sun, 27 Apr 2025 12:57:34 +0000
Message-ID: <402277.patch.984ecb5afc16@nixpkgs.nixlore.dev>
In-Reply-To: <402277@nixpkgs.nixlore.dev>
References: <402277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402277/commits/984ecb5afc160dcde5bd1596b8a04f33290ff4e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5277e97221d10982650c6f3c6ccbb9bf5912417e)
---
 pkgs/by-name/op/opera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
index 6d20657dbc6b..e7d809a01249 100644
--- a/pkgs/by-name/op/opera/package.nix
+++ b/pkgs/by-name/op/opera/package.nix
@@ -52,11 +52,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "opera";
-  version = "117.0.5408.32";
+  version = "117.0.5408.93";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-gDhSme2jUQrKqfZZef7raIylZotyzbfS35YEAuxKnBo=";
+    hash = "sha256-1Qi1Suh5gDJXFOnI3sjmLCNrNFDqV9n1sTh3rFrRBro=";
   };
 
   unpackPhase = "dpkg-deb -x $src .";
