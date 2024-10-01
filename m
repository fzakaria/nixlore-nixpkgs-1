From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.ocaml-syntax-shims: drop minimumOCamlVersion
Date: Tue, 01 Oct 2024 13:41:32 +0000
Message-ID: <345708.patch.a65fe5963e63@nixpkgs.nixlore.dev>
In-Reply-To: <345708@nixpkgs.nixlore.dev>
References: <345708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345708/commits/a65fe5963e6342f58b02e0a7e4eaf672011a6b22
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
index 49f8cb63b98b..7da96f16a884 100644
--- a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
@@ -1,8 +1,6 @@
 { lib, buildDunePackage, fetchurl }:
 
 buildDunePackage rec {
-  minimumOCamlVersion = "4.02.3";
-
   pname = "ocaml-syntax-shims";
   version = "1.0.0";
 
