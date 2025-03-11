From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_acgtk:_2.0.0_=E2=86=92_2.1.0?=
Date: Tue, 11 Mar 2025 20:26:44 +0000
Message-ID: <389070.patch.3bd5c098d8ba@nixpkgs.nixlore.dev>
In-Reply-To: <389070@nixpkgs.nixlore.dev>
References: <389070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389070/commits/3bd5c098d8ba5de757cb5e9c993f5a56f75947f1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acgtk/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ac/acgtk/package.nix b/pkgs/by-name/ac/acgtk/package.nix
index fd146618c91f..a8b32495689a 100644
--- a/pkgs/by-name/ac/acgtk/package.nix
+++ b/pkgs/by-name/ac/acgtk/package.nix
@@ -2,21 +2,20 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  dune_3,
   ocamlPackages,
 }:
 
 stdenv.mkDerivation {
 
   pname = "acgtk";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
     owner = "acg";
     repo = "dev/acgtk";
-    rev = "release-2.0.0-20231009";
-    hash = "sha256-ZymSQkBMBePPw7pJkfLkmqbIkQyIqB+7Pyrih2WAO50=";
+    tag = "release-2.1.0";
+    hash = "sha256-XuPcubt1lvnQio+km6MhmDu41NXNVXKKpzGd/Y1XzLo=";
   };
 
   strictDeps = true;
