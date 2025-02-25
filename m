From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.luqum: 0.13.0 -> 1.0.0
Date: Tue, 25 Feb 2025 04:08:55 +0000
Message-ID: <384942.patch.9da948ecc71e@nixpkgs.nixlore.dev>
In-Reply-To: <384942@nixpkgs.nixlore.dev>
References: <384942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384942/commits/9da948ecc71e88f81492a4a5ee39e9a8dd999be5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/luqum/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/luqum/default.nix b/pkgs/development/python-modules/luqum/default.nix
index 21765e76d0ea..2a374d8ab3e7 100644
--- a/pkgs/development/python-modules/luqum/default.nix
+++ b/pkgs/development/python-modules/luqum/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "luqum";
-  version = "0.13.0";
+  version = "1.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "jurismarches";
     repo = "luqum";
     tag = version;
-    hash = "sha256-lcJCLl0crCl3Y5UlWBMZJR2UtVP96gaJNRxwY9Xn7TM=";
+    hash = "sha256-X1P7sACcp2yVjW3xWmD88iDT4T9dSDi8yxwDFaRbEsc=";
   };
 
   postPatch = ''
@@ -52,7 +52,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Lucene query parser generating ElasticSearch queries";
     homepage = "https://github.com/jurismarches/luqum";
-    changelog = "https://github.com/jurismarches/luqum/releases/tag/${version}";
+    changelog = "https://github.com/jurismarches/luqum/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ happysalada ];
   };
