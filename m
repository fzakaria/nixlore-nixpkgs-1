From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: 4.3.8 -> 4.3.9
Date: Sat, 21 Dec 2024 20:53:24 +0000
Message-ID: <367213.patch.4c38c23dd89b@nixpkgs.nixlore.dev>
In-Reply-To: <367213@nixpkgs.nixlore.dev>
References: <367213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367213/commits/4c38c23dd89b442a16da17478fec7cc3e8bf7f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index f2ff02334168..5a1b997d84ea 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,7 +6,7 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
-  version = "4.3.8";
+  version = "4.3.9";
   format = "setuptools";
 
   # Project has no unit tests
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-x2kIQOwbokJ0/uOafWZp0X67FmuEjF0WvI4D4jCLWnk=";
+    hash = "sha256-CoPQMEk8eagYU/TfaPAM6ItfSCZbrvzUww8H9ND8VUk=";
   };
 
   meta = with lib; {
