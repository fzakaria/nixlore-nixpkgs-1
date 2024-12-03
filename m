From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python311Packages.pyasn: 1.6.1 -> 1.6.2"
Date: Tue, 03 Dec 2024 03:06:13 +0000
Message-ID: <361308.patch.f18f4582fa42@nixpkgs.nixlore.dev>
In-Reply-To: <361308@nixpkgs.nixlore.dev>
References: <361308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361308/commits/f18f4582fa42d006072b00360a6b0e3e8a13a8ba
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag 1.6.2 was deleted upstream.

This reverts commit 28bbd026abf973899de7bd6cf08263ec8d5bdf1f.
---
 pkgs/development/python-modules/pyasn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyasn/default.nix b/pkgs/development/python-modules/pyasn/default.nix
index 7e684c27ae1e..f0436a6bdc2a 100644
--- a/pkgs/development/python-modules/pyasn/default.nix
+++ b/pkgs/development/python-modules/pyasn/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyasn";
-  version = "1.6.2";
+  version = "1.6.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-otVfs+5HlHYJ9QIRylsLrEEahvPJNfuSyksLirfGaP8=";
+    hash = "sha256-6UK1SRY2Pse4tw6urs0OtOQe8bz0ojl7KabXFfzN+SU=";
   };
 
   datasrc = fetchFromGitHub {
