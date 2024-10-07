From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ephem: 4.1.5 -> 4.1.6
Date: Mon, 07 Oct 2024 07:31:58 +0000
Message-ID: <347031.patch.ee313ed048db@nixpkgs.nixlore.dev>
In-Reply-To: <347031@nixpkgs.nixlore.dev>
References: <347031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347031/commits/ee313ed048dbcab2cb4e8165d0da56f80b979b34
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ephem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index 6b0b760b978f..c3c0a9c0bc1b 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "ephem";
-  version = "4.1.5";
+  version = "4.1.6";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DGSoqkAVdMdZQgRbmvcNFlbhTFNmFRwMu0AMvu3CNio=";
+    hash = "sha256-DtLk6nb52z7t4iBK2rivPxcIIBx8BO6FEecQpUymQl8=";
   };
 
   nativeCheckInputs = [
