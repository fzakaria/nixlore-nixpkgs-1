From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python313Packages.findpython: 0.6.2 -> 0.6.3
Date: Thu, 13 Mar 2025 18:13:53 +0000
Message-ID: <389579.patch.7b5fa9b18700@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/7b5fa9b18700c474b61620fa8705d0a99e24e644
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/frostming/findpython/releases/tag/0.6.3
---
 pkgs/development/python-modules/findpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/findpython/default.nix b/pkgs/development/python-modules/findpython/default.nix
index 16cb43c7d198..b755709b553a 100644
--- a/pkgs/development/python-modules/findpython/default.nix
+++ b/pkgs/development/python-modules/findpython/default.nix
@@ -16,7 +16,7 @@
 
 let
   pname = "findpython";
-  version = "0.6.2";
+  version = "0.6.3";
 in
 buildPythonPackage {
   inherit pname version;
@@ -26,7 +26,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4MdbqfNaf5u0Qj6zG9FzWMzPFXYbaDcxdxkXeu/0ZyM=";
+    hash = "sha256-WGPqVVVtiq3Gk0gaFKxPNiSVJxnvwcVZGrsLSp6WXJQ=";
   };
 
   nativeBuildInputs = [ pdm-backend ];
