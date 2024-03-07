From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyp: 1.1.0 -> 1.2.0
Date: Thu, 07 Mar 2024 18:36:39 +0000
Message-ID: <294107.patch.90c6a211a3fe@nixpkgs.nixlore.dev>
In-Reply-To: <294107@nixpkgs.nixlore.dev>
References: <294107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294107/commits/90c6a211a3fe14cb35e6f167bab5127249adc45b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
index 1ba4629220db..850c217d2d56 100644
--- a/pkgs/by-name/py/pyp/package.nix
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.1.0";
+  version = "1.2.0";
 in python3.pkgs.buildPythonApplication {
   pname = "pyp";
   inherit version;
@@ -15,8 +15,8 @@ in python3.pkgs.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "hauntsaninja";
     repo = "pyp";
-    rev = "v${version}";
-    hash = "sha256-A1Ip41kxH17BakHEWEuymfa24eBEl5FIHAWL+iZFM4I=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hnEgqWOIVj2ugOhd2aS9IulfkVnrlkhwOtrgH4qQqO8=";
   };
 
   nativeBuildInputs = [
