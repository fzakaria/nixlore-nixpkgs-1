From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update pkgs/development/python-modules/python-coinmarketcap/default.nix
Date: Sun, 13 Apr 2025 23:27:37 +0000
Message-ID: <398465.patch.e1943c444581@nixpkgs.nixlore.dev>
In-Reply-To: <398465@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465/commits/e1943c444581a152f8b91a55211636ce04ee9ef8
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/development/python-modules/python-coinmarketcap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
index a677715694e4..84b2d52856c6 100644
--- a/pkgs/development/python-modules/python-coinmarketcap/default.nix
+++ b/pkgs/development/python-modules/python-coinmarketcap/default.nix
@@ -17,6 +17,7 @@ buildPythonPackage rec {
     rev = "de069d55d7cc5eea9cd194b47d4609c4846d59d1";
     hash = "sha256-FQIfDV7O3z5S2HGKi2k8NPsvkAS66rsueggoSAGvbVU=";
   };
+build-system = [ setuptools ];
 
   dependencies = [
     requests
