From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.parse-type: 0.6.2 -> 0.6.3
Date: Mon, 26 Aug 2024 23:44:47 +0000
Message-ID: <337590.patch.b21149a547a0@nixpkgs.nixlore.dev>
In-Reply-To: <337590@nixpkgs.nixlore.dev>
References: <337590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337590/commits/b21149a547a04e53c969c078862a590b3cb19e2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parse-type/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parse-type/default.nix b/pkgs/development/python-modules/parse-type/default.nix
index 69f562f512ff..2e2a8dcba79c 100644
--- a/pkgs/development/python-modules/parse-type/default.nix
+++ b/pkgs/development/python-modules/parse-type/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "parse-type";
-  version = "0.6.2";
+  version = "0.6.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jenisys";
     repo = "parse_type";
     rev = "refs/tags/v${version}";
-    hash = "sha256-dunvcSi+nN5VruvRUPIEpkyUsmeS+kIYDfS8ibDR96s=";
+    hash = "sha256-oKPyzEKrP9umnDzPC3HwSgWmWkCg/h0ChYVrpseklf8=";
   };
 
   propagatedBuildInputs = [
