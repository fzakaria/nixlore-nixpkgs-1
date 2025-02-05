From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.millheater: 0.12.2 -> 0.12.3
Date: Wed, 05 Feb 2025 08:06:33 +0000
Message-ID: <379522.patch.11c4dc84184b@nixpkgs.nixlore.dev>
In-Reply-To: <379522@nixpkgs.nixlore.dev>
References: <379522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379522/commits/11c4dc84184bdc6f78b2ca5252bfc5c6930d6be2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pymill/compare/refs/tags/012.2...0.12.3

Changelog: https://github.com/Danielhiversen/pymill/releases/tag/0.12.3
---
 pkgs/development/python-modules/millheater/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/millheater/default.nix b/pkgs/development/python-modules/millheater/default.nix
index b36bffd9eedd..99eca754445e 100644
--- a/pkgs/development/python-modules/millheater/default.nix
+++ b/pkgs/development/python-modules/millheater/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "millheater";
-  version = "0.12.2";
+  version = "0.12.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
