From: "Timothy Whitfield" <whitfieldts@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wyoming: 1.4.0 -> 1.4.2
Date: Tue, 16 Jan 2024 00:43:36 +0000
Message-ID: <281247.patch.2802ef6cffa8@nixpkgs.nixlore.dev>
In-Reply-To: <281247@nixpkgs.nixlore.dev>
References: <281247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281247/commits/2802ef6cffa8c8391697c32736c96f35e8cc6f9b
X-GitHub-Login: whitfieldts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wyoming/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wyoming/default.nix b/pkgs/development/python-modules/wyoming/default.nix
index 715c20b842ac..c615342ad4c9 100644
--- a/pkgs/development/python-modules/wyoming/default.nix
+++ b/pkgs/development/python-modules/wyoming/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "wyoming";
-  version = "1.4.0";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming";
     rev = "refs/tags/${version}";
-    hash = "sha256-59/6tRHHAu31VFuKhj2LCEUqkdVi81fu5POuGJmw9bw=";
+    hash = "sha256-uMUx+fEjNg4yGJE4NQOjM5kP4LM1LHIhNfAR1ohzCpg=";
   };
 
   nativeBuildInputs = [
