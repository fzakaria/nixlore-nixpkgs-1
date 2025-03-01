From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pylast: 5.3.0 -> 5.4.0
Date: Sat, 01 Mar 2025 10:12:58 +0000
Message-ID: <386045.patch.145fa2ff35ae@nixpkgs.nixlore.dev>
In-Reply-To: <386045@nixpkgs.nixlore.dev>
References: <386045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386045/commits/145fa2ff35ae1a7a3e4866b9d96e010ca43e25b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: pylast/pylast@refs/tags/5.3.0...5.4.0

Changelog: https://github.com/pylast/pylast/releases/tag/5.4.0
---
 pkgs/development/python-modules/pylast/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
index fe289bbd9154..998b38ccbe8e 100644
--- a/pkgs/development/python-modules/pylast/default.nix
+++ b/pkgs/development/python-modules/pylast/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "pylast";
-  version = "5.3.0";
+  version = "5.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "pylast";
     repo = "pylast";
     tag = version;
-    hash = "sha256-dgqTNISeyBkZ2m68pqw5rsoyPxLW4wWkv6iqq9bD5Ek=";
+    hash = "sha256-QSCqgvhlH87adSq/SYhM/Fxgl7+UOuW9pfUr/q7K36A=";
   };
 
   build-system = [
