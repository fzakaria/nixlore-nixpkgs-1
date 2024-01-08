From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.types-tabulate: 0.9.0.3 -> 0.9.0.20240106
Date: Mon, 08 Jan 2024 11:13:33 +0000
Message-ID: <279583.patch.9ac5b71b5b3f@nixpkgs.nixlore.dev>
In-Reply-To: <279583@nixpkgs.nixlore.dev>
References: <279583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279583/commits/9ac5b71b5b3f8434fa9c1a09aca4bbbf0b0f6314
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tabulate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index 9aa9fc0f5f67..0982b250abb8 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -5,12 +5,12 @@
 
 buildPythonPackage rec {
   pname = "types-tabulate";
-  version = "0.9.0.3";
+  version = "0.9.0.20240106";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GXZR+dZGcZPNFm2FABFqbTom8qTrLbCTvJU17hwL5V4=";
+    hash = "sha256-ybbbEN1/z1W9FxLdNTf4bdznKgj9Yrsa9DOMcJbOlH4=";
   };
 
   # Module doesn't have tests
