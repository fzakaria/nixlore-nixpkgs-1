From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pretalx: relax beautifulsoup4 constraint
Date: Sat, 24 May 2025 01:40:00 +0000
Message-ID: <410371.patch.e6a6ace9107e@nixpkgs.nixlore.dev>
In-Reply-To: <410371@nixpkgs.nixlore.dev>
References: <410371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410371/commits/e6a6ace9107e402214ae04fb928e922470b96828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 66afbf46c56f..75e295f53d64 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -80,6 +80,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "bleach"
+    "beautifulsoup4"
     "celery"
     "css-inline"
     "cssutils"
