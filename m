From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.std-uritemplate: refactor
Date: Thu, 11 Apr 2024 21:41:54 +0000
Message-ID: <303466.patch.50b7b8575496@nixpkgs.nixlore.dev>
In-Reply-To: <303466@nixpkgs.nixlore.dev>
References: <303466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303466/commits/50b7b8575496aea55cb8da449ae583a7cbbb3ca4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/std-uritemplate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index ec7d50e2c1d7..e2adaa5d3a97 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-85dldY+2WB+Hn6fBBHoKJ7fIe7fDyddYxAjDD83lHGc=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
