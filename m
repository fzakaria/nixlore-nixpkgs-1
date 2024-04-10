From: "Corinna Raab" <cor.rizzle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.clifford: add meta.changelog
Date: Wed, 10 Apr 2024 22:19:14 +0000
Message-ID: <303231.patch.13ceab759532@nixpkgs.nixlore.dev>
In-Reply-To: <303231@nixpkgs.nixlore.dev>
References: <303231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303231/commits/13ceab7595325852f91ae22deae0009a80f77df7
X-GitHub-Login: cor-rizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clifford/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
index 84859729c5b1..29086e65b281 100644
--- a/pkgs/development/python-modules/clifford/default.nix
+++ b/pkgs/development/python-modules/clifford/default.nix
@@ -62,6 +62,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Numerical Geometric Algebra Module";
     homepage = "https://clifford.readthedocs.io";
+    changelog = "https://github.com/pygae/clifford/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ];
   };
