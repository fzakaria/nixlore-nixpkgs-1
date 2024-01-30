From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.dissect-cstruct: update disabled
Date: Tue, 30 Jan 2024 19:17:06 +0000
Message-ID: <285052.patch.c3d57efe3b42@nixpkgs.nixlore.dev>
In-Reply-To: <285052@nixpkgs.nixlore.dev>
References: <285052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285052/commits/c3d57efe3b424b9b84811c6c92a2745c43f435cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-cstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-cstruct/default.nix b/pkgs/development/python-modules/dissect-cstruct/default.nix
index 32e30dbad6a2..bcc86b1f7588 100644
--- a/pkgs/development/python-modules/dissect-cstruct/default.nix
+++ b/pkgs/development/python-modules/dissect-cstruct/default.nix
@@ -10,9 +10,9 @@
 buildPythonPackage rec {
   pname = "dissect-cstruct";
   version = "3.12";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.12";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "fox-it";
