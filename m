From: "Yuto Oguchi" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] git-filter-repo: update packaging option
Date: Thu, 15 Feb 2024 09:39:13 +0000
Message-ID: <288999.patch.143d27657107@nixpkgs.nixlore.dev>
In-Reply-To: <288999@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999/commits/143d276571073a166b866716ed5a8bca888b0fb2
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

format="setuptools" is legacy

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/git-filter-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index e19d3b05b83c..2594781ae260 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pname = "git-filter-repo";
   version = "2.38.0";
   docs_version = "01ead411966a83dfcfb35f9d2e8a9f7f215eaa65";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.5";
 
