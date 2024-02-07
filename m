From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wandb: prefer `pyproject = true`
Date: Wed, 07 Feb 2024 00:26:08 +0000
Message-ID: <286848.patch.ec752e7ba24e@nixpkgs.nixlore.dev>
In-Reply-To: <286848@nixpkgs.nixlore.dev>
References: <286848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286848/commits/ec752e7ba24ecc2d1dcf0bc071d3af0305c3c710
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/wandb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index f34aab546ada..13936805122c 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -56,7 +56,7 @@
 buildPythonPackage rec {
   pname = "wandb";
   version = "0.16.3";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
