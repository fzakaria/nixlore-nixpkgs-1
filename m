From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] Update pkgs/development/python-modules/posting/default.nix
Date: Wed, 12 Feb 2025 13:47:41 +0000
Message-ID: <381460.patch.0dc7767fcd56@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/0dc7767fcd560db4d01993347198727edd712993
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/development/python-modules/posting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index 961ca495823c..cbc61bed118f 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -42,7 +42,7 @@
     ];
   };
 
-in python3Packages.buildPythonPackage rec {
+in buildPythonPackage rec {
   pname = "posting";
   version = "2.3.0";
 
