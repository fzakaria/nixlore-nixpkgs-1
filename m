From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qt6Packages.qtdeclarative: drop unused argument
Date: Wed, 11 Jun 2025 21:45:52 +0000
Message-ID: <415974.patch.20b14b4e6696@nixpkgs.nixlore.dev>
In-Reply-To: <415974@nixpkgs.nixlore.dev>
References: <415974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415974/commits/20b14b4e6696a930dc45dddd039a0fc3a777b8a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f43c0e780e881405a0bd60fb820d1289a844d2e2)
---
 .../development/libraries/qt-6/modules/qtdeclarative/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 33361d867a53..fe554c46e2a3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -10,7 +10,6 @@
   lib,
   pkgsBuildBuild,
   replaceVars,
-  fetchpatch2,
 }:
 
 qtModule {
