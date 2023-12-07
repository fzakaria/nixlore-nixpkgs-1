From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.zope_event: 4.6 -> 5.0
Date: Thu, 07 Dec 2023 20:56:59 +0000
Message-ID: <272760.patch.69f14b4490b2@nixpkgs.nixlore.dev>
In-Reply-To: <272760@nixpkgs.nixlore.dev>
References: <272760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272760/commits/69f14b4490b27dd94383e8191b6c9a07d6bb8b4e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.event/blob/5.0/CHANGES.rst
---
 pkgs/development/python-modules/zope_event/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope_event/default.nix b/pkgs/development/python-modules/zope_event/default.nix
index 8ae3dd09ab66..b8e40f128047 100644
--- a/pkgs/development/python-modules/zope_event/default.nix
+++ b/pkgs/development/python-modules/zope_event/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "zope-event";
-  version = "4.6";
+  version = "5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "zope.event";
     inherit version;
-    hash = "sha256-gdmIEwRvyGzEE242mP7mKKMoL5wyDbGGWMIXSSNfzoA=";
+    hash = "sha256-usRA2NmJG0Bo4rWixeLJdlqd92KUS9ppVflrubkeZ80=";
   };
 
   nativeBuildInputs = [
