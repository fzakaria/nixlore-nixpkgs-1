From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mir-eval: add missing dependency
Date: Mon, 09 Jun 2025 19:57:28 +0000
Message-ID: <415398.patch.7a47f5a3e4a4@nixpkgs.nixlore.dev>
In-Reply-To: <415398@nixpkgs.nixlore.dev>
References: <415398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415398/commits/7a47f5a3e4a4c5a02ae107a7fcd3a40c4a0bdcde
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mir-eval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mir-eval/default.nix b/pkgs/development/python-modules/mir-eval/default.nix
index 603fba5879bf..bff75bc26a1e 100644
--- a/pkgs/development/python-modules/mir-eval/default.nix
+++ b/pkgs/development/python-modules/mir-eval/default.nix
@@ -6,6 +6,7 @@
   six,
   numpy,
   scipy,
+  decorator,
   matplotlib,
 }:
 
@@ -25,6 +26,7 @@ buildPythonPackage rec {
     six
     numpy
     scipy
+    decorator
     matplotlib
   ];
 
