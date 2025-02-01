From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fastcore: 1.7.28 -> 1.7.29
Date: Sat, 01 Feb 2025 10:35:09 +0000
Message-ID: <378497.patch.732b7a0eb5bc@nixpkgs.nixlore.dev>
In-Reply-To: <378497@nixpkgs.nixlore.dev>
References: <378497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378497/commits/732b7a0eb5bc9b16aae203b609b275a6e4e969e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/refs/tags/1.7.28...1.7.29

Changelog: https://github.com/fastai/fastcore/blob/1.7.29/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 80292790230a..9bec5b02bfb6 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.7.28";
+  version = "1.7.29";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
