From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastcore: 1.7.25 -> 1.7.26
Date: Fri, 13 Dec 2024 12:27:26 +0000
Message-ID: <364905.patch.ac25fc5158d9@nixpkgs.nixlore.dev>
In-Reply-To: <364905@nixpkgs.nixlore.dev>
References: <364905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364905/commits/ac25fc5158d943cc8e61802148f3751327168175
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/None...1.7.26

Changelog: https://github.com/fastai/fastcore/blob/1.7.26/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index d7f6d3b67ae9..670a2d933174 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.7.25";
+  version = "1.7.26";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
