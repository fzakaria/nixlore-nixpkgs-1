From: "Luke Granger-Brown" <github@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiolifx-themes: bump minimum python requirement to 3.12
Date: Mon, 09 Jun 2025 04:54:59 +0000
Message-ID: <415190.patch.bdb250203a4b@nixpkgs.nixlore.dev>
In-Reply-To: <415190@nixpkgs.nixlore.dev>
References: <415190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415190/commits/bdb250203a4b6e4db4be7666257422cb0d155af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/aiolifx-themes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiolifx-themes/default.nix b/pkgs/development/python-modules/aiolifx-themes/default.nix
index 7034b30d9fca..a128aa45da26 100644
--- a/pkgs/development/python-modules/aiolifx-themes/default.nix
+++ b/pkgs/development/python-modules/aiolifx-themes/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
