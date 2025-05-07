From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.millheater: 0.12.3 -> 012.2
Date: Wed, 07 May 2025 21:46:49 +0000
Message-ID: <405071.patch.5431edc2cf30@nixpkgs.nixlore.dev>
In-Reply-To: <405071@nixpkgs.nixlore.dev>
References: <405071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405071/commits/5431edc2cf308d5a391120502ec2caab6ffeac31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/millheater/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/millheater/default.nix b/pkgs/development/python-modules/millheater/default.nix
index a66ef7896ff9..0a36ae615300 100644
--- a/pkgs/development/python-modules/millheater/default.nix
+++ b/pkgs/development/python-modules/millheater/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "millheater";
-  version = "0.12.3";
+  version = "012.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
