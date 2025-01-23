From: "Boris Petrov" <boris.v.petrov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kalamine: 0.22 -> 0.38
Date: Thu, 23 Jan 2025 13:21:58 +0000
Message-ID: <376124.patch.96c675c49d23@nixpkgs.nixlore.dev>
In-Reply-To: <376124@nixpkgs.nixlore.dev>
References: <376124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376124/commits/96c675c49d2390bf44cab440fdab149f7cf0ab16
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kalamine/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kalamine/package.nix b/pkgs/by-name/ka/kalamine/package.nix
index adfdc494077b..0d379dd1d126 100644
--- a/pkgs/by-name/ka/kalamine/package.nix
+++ b/pkgs/by-name/ka/kalamine/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "kalamine";
-  version = "0.22";
+  version = "0.38";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OneDeadKey";
     repo = "kalamine";
     rev = "v${version}";
-    hash = "sha256-SPXVFeysVF/6RqjhXmlPc+3m5vnVndJb7LQshQZBeg8=";
+    hash = "sha256-eDOwoI7S0l48oOWWDaBbDlC0A8RtPEA+FDCHpPur0OQ=";
   };
 
   nativeBuildInputs = [
@@ -22,7 +22,9 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     click
+    livereload
     lxml
+    progress
     pyyaml
     tomli
   ];
