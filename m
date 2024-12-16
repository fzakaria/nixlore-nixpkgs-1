From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastcore: 1.7.26 -> 1.7.27
Date: Mon, 16 Dec 2024 16:26:02 +0000
Message-ID: <365644.patch.7d275ae0ad6a@nixpkgs.nixlore.dev>
In-Reply-To: <365644@nixpkgs.nixlore.dev>
References: <365644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365644/commits/7d275ae0ad6a3fda10ad10215e442c6faa551b52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/None...1.7.27

Changelog: https://github.com/fastai/fastcore/blob/1.7.27/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 670a2d933174..452cc4853ce9 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.7.26";
+  version = "1.7.27";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
