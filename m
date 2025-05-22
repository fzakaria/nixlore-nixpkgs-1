From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.igloohome-api: 0.1.0 -> 0.1.1
Date: Thu, 22 May 2025 21:02:51 +0000
Message-ID: <409900.patch.ecc5126fd062@nixpkgs.nixlore.dev>
In-Reply-To: <409900@nixpkgs.nixlore.dev>
References: <409900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409900/commits/ecc5126fd0629d6a20c42af5fb0ba080894e0a51
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keithle888/igloohome-api/compare/refs/tags/v0.1.0...refs/tags/v0.1.1

Changelog: https://github.com/keithle888/igloohome-api/releases/tag/v0.1.1
---
 pkgs/development/python-modules/igloohome-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/igloohome-api/default.nix b/pkgs/development/python-modules/igloohome-api/default.nix
index e119d7d8b0f2..18b82b492eae 100644
--- a/pkgs/development/python-modules/igloohome-api/default.nix
+++ b/pkgs/development/python-modules/igloohome-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "igloohome-api";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keithle888";
     repo = "igloohome-api";
     tag = "v${version}";
-    hash = "sha256-CFxVZiga6008oNbacK12t7U8mOvL8YgEgQ82MsvZ46w=";
+    hash = "sha256-BLmmypbvYTgQisT0+9Ym1ZTK6asAP2tWXP2DWhKYM7U=";
   };
 
   build-system = [ hatchling ];
