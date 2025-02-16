From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.millheater: 0.12.3 -> 012.2
Date: Sun, 16 Feb 2025 16:06:50 +0000
Message-ID: <382603.patch.14a99b20699a@nixpkgs.nixlore.dev>
In-Reply-To: <382603@nixpkgs.nixlore.dev>
References: <382603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382603/commits/14a99b20699aaddfcdfdd8d1368c9469445079d4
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
