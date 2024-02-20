From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] units: 2.22 -> 2.23
Date: Tue, 20 Feb 2024 19:37:59 +0000
Message-ID: <290248.patch.08e7fe9f69ce@nixpkgs.nixlore.dev>
In-Reply-To: <290248@nixpkgs.nixlore.dev>
References: <290248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290248/commits/08e7fe9f69ce24470baa8823ea40513c45c6add8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/units/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/units/default.nix b/pkgs/tools/misc/units/default.nix
index 56dc43e7f61d..63f483414bb4 100644
--- a/pkgs/tools/misc/units/default.nix
+++ b/pkgs/tools/misc/units/default.nix
@@ -14,11 +14,11 @@ let pythonEnv = pythonPackages.python.withPackages(ps: [
     ]);
 in stdenv.mkDerivation rec {
   pname = "units";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchurl {
     url = "mirror://gnu/units/${pname}-${version}.tar.gz";
-    sha256 = "sha256-XRPhIHch/ncm2Qa6HZLcDt2qn8JnWe0i47jRp5MSWEg=";
+    sha256 = "sha256-2Ve0USRZJcnmFMRRM5dEljDq+SvWK4SVugm741Ghc3A=";
   };
 
   buildInputs = [ readline ]
