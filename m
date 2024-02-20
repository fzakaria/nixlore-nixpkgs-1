From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/a2wsgi/default.nix
Date: Tue, 20 Feb 2024 20:00:40 +0000
Message-ID: <290255.patch.53baae6a3994@nixpkgs.nixlore.dev>
In-Reply-To: <290255@nixpkgs.nixlore.dev>
References: <290255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290255/commits/53baae6a3994ab20c6a46cc17afc857e656f94aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/a2wsgi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/a2wsgi/default.nix b/pkgs/development/python-modules/a2wsgi/default.nix
index ea19ee098330..dc19f1506958 100644
--- a/pkgs/development/python-modules/a2wsgi/default.nix
+++ b/pkgs/development/python-modules/a2wsgi/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "a2wsgi";
   version = "1.10.2";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
