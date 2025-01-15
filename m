From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.svg2tikz: unbreak
Date: Wed, 15 Jan 2025 23:45:11 +0000
Message-ID: <374170.patch.561e1a72b8d0@nixpkgs.nixlore.dev>
In-Reply-To: <374170@nixpkgs.nixlore.dev>
References: <374170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374170/commits/561e1a72b8d001d6603d2d0583d5bdb2f1139745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3.3.0 provides compatibility with Inkscape 1.4.
---
 pkgs/development/python-modules/svg2tikz/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
index 9a3eedf840f2..730100827611 100644
--- a/pkgs/development/python-modules/svg2tikz/default.nix
+++ b/pkgs/development/python-modules/svg2tikz/default.nix
@@ -50,6 +50,5 @@ buildPythonPackage rec {
       dotlambda
       gal_bolle
     ];
-    broken = true;
   };
 }
