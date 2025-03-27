From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_51/66]_vala=5F0=5F56:_0.56.17_=E2=86=92_0.56.18?=
Date: Thu, 27 Mar 2025 16:32:05 +0000
Message-ID: <393771.patch.ba5ff2cc6a3d@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/ba5ff2cc6a3d7b3792c40a1107fd1f2c8436fdb8
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/vala/-/compare/0.56.17...0.56.18
---
 pkgs/development/compilers/vala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 0c5c18277e2a..84d60be780b1 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -131,8 +131,8 @@ let
 in
 rec {
   vala_0_56 = generic {
-    version = "0.56.17";
-    hash = "sha256-JhAMTk7wBJxhknXxQNl89WWIPQDHVDyCvM5aQmk07Wo=";
+    version = "0.56.18";
+    hash = "sha256-8q/+fUCrY9uOe57MP2vcnC/H4xNMhP8teV9IL+kmo4I=";
   };
 
   vala = vala_0_56;
