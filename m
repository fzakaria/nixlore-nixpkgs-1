From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pygobject-stubs: refactor
Date: Thu, 04 Apr 2024 03:10:35 +0000
Message-ID: <301422.patch.b41f7e8f1f41@nixpkgs.nixlore.dev>
In-Reply-To: <301422@nixpkgs.nixlore.dev>
References: <301422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301422/commits/b41f7e8f1f41f4fe69ac3bcff655c836d0fe6aaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygobject-stubs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index f9c15fd271b0..06ec24f1350e 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-HOAG5c0fjF6RzULc1IDk7hRSlKTqtdXEM6acyJeV0DE=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
