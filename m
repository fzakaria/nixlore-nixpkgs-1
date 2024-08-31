From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.libcst: add dotlambda to maintainers
Date: Sat, 31 Aug 2024 00:37:49 +0000
Message-ID: <338508.patch.e08e458fb8b6@nixpkgs.nixlore.dev>
In-Reply-To: <338508@nixpkgs.nixlore.dev>
References: <338508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338508/commits/e08e458fb8b686703e7122852aa7bfa3164496e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libcst/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index da17f0fb968f..a0863f9bfd1c 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -99,6 +99,6 @@ buildPythonPackage rec {
       asl20
       psfl
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
