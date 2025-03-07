From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python312Packages.nocturne: use sfml_2
Date: Fri, 07 Mar 2025 00:25:12 +0000
Message-ID: <387764.patch.5029ca5480b2@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/5029ca5480b2130e960e9c4c42a622ad184314f3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nocturne/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
index 3c4ac1f6e830..3d6403452b2e 100644
--- a/pkgs/development/python-modules/nocturne/default.nix
+++ b/pkgs/development/python-modules/nocturne/default.nix
@@ -8,7 +8,7 @@
   gtest,
   setuptools,
   cmake,
-  sfml,
+  sfml_2,
   hydra-core,
   pyvirtualdisplay,
 }:
@@ -45,7 +45,7 @@ buildPythonPackage {
   nativeBuildInputs = [ cmake ];
   dontUseCmakeConfigure = true;
 
-  buildInputs = [ sfml ];
+  buildInputs = [ sfml_2 ];
 
   # hydra-core and pyvirtualdisplay are not declared as dependences but they are requirements
   dependencies = [
