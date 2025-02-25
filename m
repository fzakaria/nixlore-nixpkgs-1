From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aerosandbox: 4.2.6 -> 4.2.8
Date: Tue, 25 Feb 2025 08:14:42 +0000
Message-ID: <384959.patch.3ad4f9f03346@nixpkgs.nixlore.dev>
In-Reply-To: <384959@nixpkgs.nixlore.dev>
References: <384959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384959/commits/3ad4f9f033464ee36edea5bc50c3615c841c79b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aerosandbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
index 17bf01626067..4171664f735c 100644
--- a/pkgs/development/python-modules/aerosandbox/default.nix
+++ b/pkgs/development/python-modules/aerosandbox/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aerosandbox";
-  version = "4.2.6";
+  version = "4.2.8";
   format = "wheel";
 
   src = fetchPypi {
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
     python = "py3";
     dist = "py3";
-    hash = "sha256-jS1Eh/+2WXZkQC4pt1Rwvw7plJC1NFFC08gqzEyGir4=";
+    hash = "sha256-+rrZzaBWyc9a20bUlsB0iDqYkn+ldlKT0lFfCy2yeXk=";
   };
 
   build-system = [ setuptools ];
