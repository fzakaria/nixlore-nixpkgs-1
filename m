From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.spectral-cube: 0.6.5 -> 0.6.6
Date: Sun, 19 Jan 2025 20:24:19 +0000
Message-ID: <375144.patch.4b8e345ef6a3@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144/commits/4b8e345ef6a37056c1e404f8d129dc18abdcfeff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radio-astro-tools/spectral-cube/releases/tag/v0.6.6
---
 pkgs/development/python-modules/spectral-cube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
index d9c3e6466143..63889875708b 100644
--- a/pkgs/development/python-modules/spectral-cube/default.nix
+++ b/pkgs/development/python-modules/spectral-cube/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "spectral-cube";
-  version = "0.6.5";
+  version = "0.6.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gJzrr3+/FsQN/HHDERxf/NECArwOaTqFwmI/Q2Z9HTM=";
+    hash = "sha256-bjBghr5WrfC4NH5cyiy9RUiCmJSUHBtyD61bd1i/4kM=";
   };
 
   patches = [ ./distutils-looseversion.patch ];
