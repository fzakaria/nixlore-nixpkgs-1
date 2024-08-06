From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.deltachat2: remove libdeltchat from inputs
Date: Tue, 06 Aug 2024 11:52:46 +0000
Message-ID: <332706.patch.a589b4212c5f@nixpkgs.nixlore.dev>
In-Reply-To: <332706@nixpkgs.nixlore.dev>
References: <332706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332706/commits/a589b4212c5fcc5c86afa041607436f0958457ee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deltachat2/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deltachat2/default.nix b/pkgs/development/python-modules/deltachat2/default.nix
index 78d10679a307..cbd9fd791e6f 100644
--- a/pkgs/development/python-modules/deltachat2/default.nix
+++ b/pkgs/development/python-modules/deltachat2/default.nix
@@ -2,7 +2,6 @@
 , fetchFromGitHub
 , buildPythonPackage
 , deltachat-rpc-server
-, libdeltachat
 , setuptools-scm
 , substituteAll
 }:
@@ -37,6 +36,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/adbenitez/deltachat2";
     license = lib.licenses.mpl20;
     mainProgram = "deltachat2";
-    inherit (libdeltachat.meta) maintainers;
+    inherit (deltachat-rpc-server.meta) maintainers;
   };
 }
