From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python-coinmarketcap: nix fmt
Date: Sun, 13 Apr 2025 23:27:38 +0000
Message-ID: <398465.patch.bf3fbffcb366@nixpkgs.nixlore.dev>
In-Reply-To: <398465@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465/commits/bf3fbffcb366bc36d1c4914843bd357711f152f5
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-coinmarketcap/default.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
index 84b2d52856c6..bd81ab26498a 100644
--- a/pkgs/development/python-modules/python-coinmarketcap/default.nix
+++ b/pkgs/development/python-modules/python-coinmarketcap/default.nix
@@ -17,7 +17,8 @@ buildPythonPackage rec {
     rev = "de069d55d7cc5eea9cd194b47d4609c4846d59d1";
     hash = "sha256-FQIfDV7O3z5S2HGKi2k8NPsvkAS66rsueggoSAGvbVU=";
   };
-build-system = [ setuptools ];
+
+  build-system = [ setuptools ];
 
   dependencies = [
     requests
