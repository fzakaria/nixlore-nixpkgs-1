From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyemby: 1.9 -> 1.10
Date: Tue, 27 Aug 2024 18:17:00 +0000
Message-ID: <337758.patch.83f1488a1f1c@nixpkgs.nixlore.dev>
In-Reply-To: <337758@nixpkgs.nixlore.dev>
References: <337758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337758/commits/83f1488a1f1cd75aa9c18866d1ce7bdf9bbf1403
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mezz64/pyemby/compare/1.9...1.10
---
 pkgs/development/python-modules/pyemby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyemby/default.nix b/pkgs/development/python-modules/pyemby/default.nix
index 4233a5a817bf..5f09e2e78bcc 100644
--- a/pkgs/development/python-modules/pyemby/default.nix
+++ b/pkgs/development/python-modules/pyemby/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyemby";
-  version = "1.9";
+  version = "1.10";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mezz64";
     repo = pname;
     rev = version;
-    hash = "sha256-4mOQLfPbRzZzpNLvekJHVKiqdGGKPhW6BpKkyRfk2Pc=";
+    hash = "sha256-+A/SNMCUqo9TwWsQXwOKJCqmYhbilIdHYazLNQY+NkU=";
   };
 
   propagatedBuildInputs = [
