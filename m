From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez-matchable: 0.2 -> 20160306
Date: Sun, 13 Oct 2024 05:44:01 +0000
Message-ID: <348194.patch.1eac8cebcbd7@nixpkgs.nixlore.dev>
In-Reply-To: <348194@nixpkgs.nixlore.dev>
References: <348194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348194/commits/1eac8cebcbd76a430b21cc7469237fb9ff01ba18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/chez-modules/chez-matchable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/chez-modules/chez-matchable/default.nix b/pkgs/development/chez-modules/chez-matchable/default.nix
index b815567e4b4f..0a55dab4c47e 100644
--- a/pkgs/development/chez-modules/chez-matchable/default.nix
+++ b/pkgs/development/chez-modules/chez-matchable/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "chez-matchable";
-  version = "0.2";
+  version = "20160306";
 
   src = fetchFromGitHub {
     owner = "fedeinthemix";
     repo = "chez-matchable";
     rev = "v${version}";
-    sha256 = "sha256-UYoT8Kp1FTfiL22ntrFXFcAB1HGVrJ6p9JgvhUKi+Yo=";
+    sha256 = "sha256-Opw8m/4eKBt9Q5nb+y9/1XwUj/QTclp6+ENcREY/Fgs=";
   };
 
   buildInputs = [ chez ];
