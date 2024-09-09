From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.pyaiports: fix typo
Date: Mon, 09 Sep 2024 16:44:29 +0000
Message-ID: <340818.patch.d9a8ce569d12@nixpkgs.nixlore.dev>
In-Reply-To: <340818@nixpkgs.nixlore.dev>
References: <340818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340818/commits/d9a8ce569d12cac39565d57d77223473ff5fee97
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyairports/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyairports/default.nix b/pkgs/development/python-modules/pyairports/default.nix
index b6c8b2a8a4c4..3803d9549218 100644
--- a/pkgs/development/python-modules/pyairports/default.nix
+++ b/pkgs/development/python-modules/pyairports/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   doCheck = false;
 
-  pythonImportChecks = [ "pyairports" ];
+  pythonImportsCheck = [ "pyairports" ];
 
   meta = with lib; {
     description = "pyairports is a package which enables airport lookup by 3-letter IATA code.";
