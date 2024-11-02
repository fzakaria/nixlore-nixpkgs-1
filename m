From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.waitress: 3.0.0 -> 3.0.1
Date: Sat, 02 Nov 2024 14:48:25 +0000
Message-ID: <353141.patch.52fa1933c05e@nixpkgs.nixlore.dev>
In-Reply-To: <353141@nixpkgs.nixlore.dev>
References: <353141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353141/commits/52fa1933c05e373a38b2f3271c3d4890a9138e14
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Pylons/waitress/compare/v3.0.0...v3.0.1
---
 pkgs/development/python-modules/waitress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/waitress/default.nix b/pkgs/development/python-modules/waitress/default.nix
index 933823a748c5..85b4a1a3d6b8 100644
--- a/pkgs/development/python-modules/waitress/default.nix
+++ b/pkgs/development/python-modules/waitress/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "waitress";
-  version = "3.0.0";
+  version = "3.0.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AF2kebBBNM3Z3WAtHufEnXneBTdhDWU2dMxsveIiuKE=";
+    hash = "sha256-7wwfAg2fEqUVxOxlwHkgpwJhOvytHb/cO87CVrbAcrM=";
   };
 
   doCheck = false;
