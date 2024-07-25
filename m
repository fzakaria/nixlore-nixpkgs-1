From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Pacakges.bsuite: drop trfl dependency
Date: Thu, 25 Jul 2024 19:16:09 +0000
Message-ID: <329976.patch.8f3f5daeddde@nixpkgs.nixlore.dev>
In-Reply-To: <329976@nixpkgs.nixlore.dev>
References: <329976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329976/commits/8f3f5daedddee095b8c1dca269bfd55b575a85f4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index 177c7656a13e..71fed05fce76 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -26,7 +26,6 @@
   statsmodels,
   tensorflow-probability,
   termcolor,
-  trfl,
 }:
 
 let
@@ -83,7 +82,6 @@ let
       pytestCheckHook
       rlax
       tensorflow-probability
-      trfl
     ];
 
     pythonImportsCheck = [ "bsuite" ];
