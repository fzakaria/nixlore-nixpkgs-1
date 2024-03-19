From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.connect-box: 0.3.1 -> 0.4.0
Date: Tue, 19 Mar 2024 13:07:40 +0000
Message-ID: <297183.patch.75c61256e379@nixpkgs.nixlore.dev>
In-Reply-To: <297183@nixpkgs.nixlore.dev>
References: <297183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297183/commits/75c61256e3795f6fb64071ee3b934392d31874b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/home-assistant-ecosystem/python-connect-box/releases/tag/0.4.0
---
 pkgs/development/python-modules/connect-box/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/connect-box/default.nix b/pkgs/development/python-modules/connect-box/default.nix
index b7ba433478b2..c75621017539 100644
--- a/pkgs/development/python-modules/connect-box/default.nix
+++ b/pkgs/development/python-modules/connect-box/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "connect-box";
-  version = "0.3.1";
+  version = "0.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "connect_box";
     inherit version;
-    hash = "sha256-x1ozcj3IL+iI/QtS12yEudCqNknCmyb5ew88Z39xaLA=";
+    hash = "sha256-raekHxzju9NrFXasA/MqGvjGjAPzJDt2YX8c/T3ncbw=";
   };
 
   propagatedBuildInputs = [
