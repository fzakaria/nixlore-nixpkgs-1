From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pykulersky: 0.5.5 -> 0.5.8
Date: Thu, 06 Mar 2025 10:59:11 +0000
Message-ID: <387563.patch.5caf66731135@nixpkgs.nixlore.dev>
In-Reply-To: <387563@nixpkgs.nixlore.dev>
References: <387563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387563/commits/5caf66731135b2da85d3d6d1e5c9b92e0f4a6a85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/emlove/pykulersky/compare/0.5.5...0.5.8
---
 pkgs/development/python-modules/pykulersky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykulersky/default.nix b/pkgs/development/python-modules/pykulersky/default.nix
index 974034c58756..1c3ddaea9cd7 100644
--- a/pkgs/development/python-modules/pykulersky/default.nix
+++ b/pkgs/development/python-modules/pykulersky/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pykulersky";
-  version = "0.5.5";
+  version = "0.5.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "emlove";
     repo = pname;
     rev = version;
-    hash = "sha256-coO+WBnv5HT14ym719qr3Plm1JuiaNdAvD1QVPj65oU=";
+    hash = "sha256-BaGcsHlQpuEnUn8OgSUsJi2q89vFl7vpkinviKnUZJk=";
   };
 
   propagatedBuildInputs = [
