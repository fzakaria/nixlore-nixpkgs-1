From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] units: 2.22 -> 2.23
Date: Fri, 23 Feb 2024 11:14:12 +0000
Message-ID: <290852.patch.5ba99ec1033f@nixpkgs.nixlore.dev>
In-Reply-To: <290852@nixpkgs.nixlore.dev>
References: <290852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290852/commits/5ba99ec1033fceb318b5e4f70b2ece92cd80c31a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: R. RyanTM <ryantm-bot@ryantm.com>
---
 pkgs/by-name/un/units/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index ec4228d60ed4..dde43648cd73 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -12,11 +12,11 @@ let
   ]);
 in stdenv.mkDerivation (finalAttrs: {
   pname = "units";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchurl {
     url = "mirror://gnu/units/units-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XRPhIHch/ncm2Qa6HZLcDt2qn8JnWe0i47jRp5MSWEg=";
+    hash = "sha256-2Ve0USRZJcnmFMRRM5dEljDq+SvWK4SVugm741Ghc3A=";
   };
 
   outputs = [ "out" "info" "man" ];
