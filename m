From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.schwifty: remove unnecessary pytest-cov
Date: Tue, 12 Nov 2024 00:31:25 +0000
Message-ID: <355310.patch.e31fad4b1748@nixpkgs.nixlore.dev>
In-Reply-To: <355310@nixpkgs.nixlore.dev>
References: <355310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355310/commits/e31fad4b17481ef7334bd511d298b39cfc7d6b15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schwifty/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index ca6beb124865..d94adfdc7ba7 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -18,7 +18,6 @@
 
   # tests
   pytestCheckHook,
-  pytest-cov,
   pythonOlder,
 }:
 
@@ -50,7 +49,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pytest-cov
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
