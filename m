From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oterm: 0.8.3 -> 0.9.1
Date: Mon, 24 Feb 2025 23:00:27 +0000
Message-ID: <384885.patch.42d504994073@nixpkgs.nixlore.dev>
In-Reply-To: <384885@nixpkgs.nixlore.dev>
References: <384885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384885/commits/42d504994073614f70323a5cb331d2f11636e575
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 726aa68b2b64..348e77d1d0c6 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "oterm";
-  version = "0.8.3";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggozad";
     repo = "oterm";
     tag = version;
-    hash = "sha256-QIvnGU1BHKsJ/UMcS9zS2v9rn51wKoXvx50rGBIAzm4=";
+    hash = "sha256-DsLse1EDxnkS4C0vwMEdY5//jIxerdDxzTrIsG3eSVI=";
   };
 
   pythonRelaxDeps = [
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec {
     aiosql
     aiosqlite
     httpx
+    jinja2
     mcp
     ollama
     packaging
