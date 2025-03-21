From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fastcore: 1.7.29 -> 1.8.0
Date: Fri, 21 Mar 2025 08:24:01 +0000
Message-ID: <391767.patch.def26e99f7cd@nixpkgs.nixlore.dev>
In-Reply-To: <391767@nixpkgs.nixlore.dev>
References: <391767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391767/commits/def26e99f7cd41ecb8156dedeb4978d624856304
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/refs/tags/1.7.29...1.8.0

Changelog: https://github.com/fastai/fastcore/blob/1.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 9bec5b02bfb6..cdb83a23cab7 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.7.29";
+  version = "1.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
