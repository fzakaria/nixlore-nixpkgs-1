From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oterm: 0.9.3 -> 0.11.0
Date: Mon, 31 Mar 2025 21:12:55 +0000
Message-ID: <395015.patch.3f1f156bda6a@nixpkgs.nixlore.dev>
In-Reply-To: <395015@nixpkgs.nixlore.dev>
References: <395015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395015/commits/3f1f156bda6a2047e1b28a5f53caced78ea497db
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index f9e678ccc439..e058b2aef495 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "oterm";
-  version = "0.9.3";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggozad";
     repo = "oterm";
     tag = version;
-    hash = "sha256-2zzDVUZc+H2tBO5scRUjwz859uaQIbpvCaC0bm4B7NM=";
+    hash = "sha256-8AOmiirQeoi2qfUcvp7s1VlWrc0dobcyn1ggAMy2Ex4=";
   };
 
   pythonRelaxDeps = [
@@ -23,6 +23,7 @@ python3Packages.buildPythonApplication rec {
     "ollama"
     "packaging"
     "pillow"
+    "pydantic"
     "textual"
     "typer"
   ];
@@ -44,6 +45,7 @@ python3Packages.buildPythonApplication rec {
     rich-pixels
     textual
     textualeffects
+    textual-image
     typer
   ];
 
