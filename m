From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] omnom: 0-unstable-2024-10-01 -> 0-unstable-2024-11-20
Date: Thu, 21 Nov 2024 09:10:48 +0000
Message-ID: <357835.patch.bb3bf678201f@nixpkgs.nixlore.dev>
In-Reply-To: <357835@nixpkgs.nixlore.dev>
References: <357835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357835/commits/bb3bf678201ff12abc2ffc516db77b0addb64487
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index da1a126a4759..0b651a6451cf 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "omnom";
-  version = "0-unstable-2024-10-01";
+  version = "0-unstable-2024-11-20";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "omnom";
-    rev = "5e82dd40a36b38572b12fa8cbee6097bb40b499d";
-    hash = "sha256-IhiiabJZi+UFvtmgfxLBeuUghB64qiaR4zk3Yotld7g=";
+    rev = "dbf40c9c50b74335286faea7c5070bba11dced83";
+    hash = "sha256-dl0jfFwn+Fd8/aQNhXFNEoDIMgMia2MHZntp0EKhimg=";
     fetchSubmodules = true;
   };
 
