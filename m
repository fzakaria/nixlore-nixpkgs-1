From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.ftfy: 6.2.0 -> 6.2.3
Date: Tue, 06 Aug 2024 18:50:11 +0000
Message-ID: <332794.patch.d477ba6a98f0@nixpkgs.nixlore.dev>
In-Reply-To: <332794@nixpkgs.nixlore.dev>
References: <332794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332794/commits/d477ba6a98f0a4c12ac3b3f4bff56048d5c7b7b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ftfy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
index 2ca4ab01e716..50e66aa49542 100644
--- a/pkgs/development/python-modules/ftfy/default.nix
+++ b/pkgs/development/python-modules/ftfy/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "ftfy";
-  version = "6.2.0";
+  version = "6.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XkIUPHAl75eUTKJhnWthsGGfxmVPmHcdOehiwUJMdcA=";
+    hash = "sha256-ebUFmI8p1XelipBpr+dVU6AqRuQt5gkcBmDNxngSutw=";
   };
 
   nativeBuildInputs = [ poetry-core ];
