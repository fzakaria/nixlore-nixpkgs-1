From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/41] mycli: relax pycryptodomex
Date: Fri, 11 Dec 2026 20:45:43 +0000
Message-ID: <601023.patch.3016c1ab786d@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/3016c1ab786dba43a6c62091291f4cd31cce3cca
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/my/mycli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index bbe91377222d..bf64cee03483 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -23,6 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "pygments"
+    "pycryptodomex"
     "pymysql"
     "wcwidth"
     "sqlglot"
