From: "Luka Leer" <luka.leer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.mkdocs-material-insiders: 9.5.36-insiders-4.53.13 -> 9.5.38-insiders-4.53.13
Date: Sun, 22 Sep 2024 19:21:07 +0000
Message-ID: <343788.patch.4d6a272c371a@nixpkgs.nixlore.dev>
In-Reply-To: <343788@nixpkgs.nixlore.dev>
References: <343788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343788/commits/4d6a272c371acc0d28cda5dfeae9db6b7298a949
X-GitHub-Login: mahtaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Luka Leer <luka.leer@gmail.com>
---
 .../python-modules/mkdocs-material-insiders/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-material-insiders/default.nix b/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
index 7fb89f3c0ac1..80c776434a8d 100644
--- a/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-material";
-  version = "9.5.36-insiders-4.53.13";
+  version = "9.5.38-insiders-4.53.13";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     repo = "mkdocs-material-insiders";
     private = true;
     rev = "refs/tags/${version}";
-    hash = "sha256-jmu3TftFtNwLTTy1O14+nDQtyqlUB3uUTrFYlEsFM1A=";
+    hash = "sha256-obfepPMQnq8m3P4/kT0nPlIF8w441xqhAWOFro7cHhU=";
   };
 
   disabled = !pythonAtLeast "3.8";
