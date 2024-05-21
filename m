From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.piep: format with nixfmt
Date: Tue, 21 May 2024 06:47:37 +0000
Message-ID: <313318.patch.ea50ab34f64d@nixpkgs.nixlore.dev>
In-Reply-To: <313318@nixpkgs.nixlore.dev>
References: <313318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313318/commits/ea50ab34f64d82a4bb852eadc21f235ce4f3dced
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/piep/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/piep/default.nix b/pkgs/development/python-modules/piep/default.nix
index ec3a9f5ec53c..65d96ca5de00 100644
--- a/pkgs/development/python-modules/piep/default.nix
+++ b/pkgs/development/python-modules/piep/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, nose
-, pygments
-, isPy3k
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nose,
+  pygments,
+  isPy3k,
 }:
 
 buildPythonPackage rec {
@@ -26,5 +27,4 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ timbertson ];
     license = licenses.gpl3;
   };
-
 }
