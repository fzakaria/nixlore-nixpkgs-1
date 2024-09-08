From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.cython: reword comment
Date: Sun, 08 Sep 2024 19:28:08 +0000
Message-ID: <340579.patch.0ce53ae92769@nixpkgs.nixlore.dev>
In-Reply-To: <340579@nixpkgs.nixlore.dev>
References: <340579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340579/commits/0ce53ae927693ec58b06b864b92c411fff35fa2f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 889ca84f6471..739bf5d99362 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -83,7 +83,7 @@ buildPythonPackage rec {
     inherit pygame-ce sage;
   };
 
-  # force regeneration of generated code in source distributions
+  # Force code regeneration in source distributions
   # https://github.com/cython/cython/issues/5089
   setupHook = ./setup-hook.sh;
 
