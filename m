From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python313Packages.tzlocal: 5.2 -> 5.3
Date: Fri, 07 Mar 2025 09:57:55 +0000
Message-ID: <387840.patch.424bdebf8a36@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/424bdebf8a36d1e216dc8a8d2cf74e95ad6419d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/regebro/tzlocal/blob/5.3/CHANGES.txt
---
 pkgs/development/python-modules/tzlocal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tzlocal/default.nix b/pkgs/development/python-modules/tzlocal/default.nix
index a4e6ba12061c..427d31ccbcb7 100644
--- a/pkgs/development/python-modules/tzlocal/default.nix
+++ b/pkgs/development/python-modules/tzlocal/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tzlocal";
-  version = "5.2"; # version needs to be compatible with APScheduler
+  version = "5.3"; # version needs to be compatible with APScheduler
 
   disabled = pythonOlder "3.8";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jTmSBVePGpNCgWQJzB5GqT69V1XjnqLYUzS+qRG/Dm4=";
+    hash = "sha256-L6+/wH6di0mt4Y+JjWvNN66IzjrWSGhCouTwOvaDI9I=";
   };
 
   nativeBuildInputs = [ setuptools ];
