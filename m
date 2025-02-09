From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.icontract: relax deps
Date: Sun, 09 Feb 2025 08:02:34 +0000
Message-ID: <380554.patch.63e2fb78322a@nixpkgs.nixlore.dev>
In-Reply-To: <380554@nixpkgs.nixlore.dev>
References: <380554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380554/commits/63e2fb78322ae53a81be727bbb26a6c6541dbb55
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/icontract/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
index 9ae20a1943d2..d5584869bc69 100644
--- a/pkgs/development/python-modules/icontract/default.nix
+++ b/pkgs/development/python-modules/icontract/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage rec {
     asttokens
     typing-extensions
   ];
+  pythonRelaxDeps = [
+    "asttokens"
+  ];
 
   nativeCheckInputs = [
     astor
