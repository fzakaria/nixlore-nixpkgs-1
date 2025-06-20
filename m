From: "ironhak" <crest.arbours-0k@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Fri, 20 Jun 2025 10:16:35 +0000
Message-ID: <418392.patch.c691d462c06f@nixpkgs.nixlore.dev>
In-Reply-To: <418392@nixpkgs.nixlore.dev>
References: <418392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418392/commits/c691d462c06fb4d95b971c9b2a27b4749575c0da
X-GitHub-Login: ironhak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New backtesting library version
---
 pkgs/development/python-modules/backtesting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/backtesting/default.nix b/pkgs/development/python-modules/backtesting/default.nix
index 162f88ef377e..70050d54ba71 100644
--- a/pkgs/development/python-modules/backtesting/default.nix
+++ b/pkgs/development/python-modules/backtesting/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "backtesting";
-  version = "0.6.3";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchPypi {
