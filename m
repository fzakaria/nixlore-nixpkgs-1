From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.radish-bdd: disable 3.9 and older since it breaks
Date: Sat, 02 Nov 2024 16:39:59 +0000
Message-ID: <353167.patch.bcf8a7f4e0ed@nixpkgs.nixlore.dev>
In-Reply-To: <353167@nixpkgs.nixlore.dev>
References: <353167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353167/commits/bcf8a7f4e0edb7cd5fa84b158a9b0cda43824825
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radish-bdd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/radish-bdd/default.nix b/pkgs/development/python-modules/radish-bdd/default.nix
index 06e41abca237..6ce30ff6f81c 100644
--- a/pkgs/development/python-modules/radish-bdd/default.nix
+++ b/pkgs/development/python-modules/radish-bdd/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   version = "0.17.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = pname;
