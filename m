From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.awa:_0.5.1_=E2=86=92_0.5.2?=
Date: Tue, 24 Jun 2025 20:54:02 +0000
Message-ID: <419686.patch.c96604fa5f91@nixpkgs.nixlore.dev>
In-Reply-To: <419686@nixpkgs.nixlore.dev>
References: <419686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419686/commits/c96604fa5f91ea0870f4ae387fb06d11b4e0d9a0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/awa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index 5f563725ed9b..236661b518a0 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -16,17 +16,16 @@
   cmdliner,
   base64,
   zarith,
+  mirage-mtime,
 }:
 
 buildDunePackage rec {
   pname = "awa";
-  version = "0.5.1";
-
-  minimalOCamlVersion = "4.10";
+  version = "0.5.2";
 
   src = fetchurl {
     url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    hash = "sha256-bd6vBgUwJh1MUlrgbdbBVTZMd3gcJGIX8EEJ5872n14=";
+    hash = "sha256-64gloekVN0YsBwUodrJc6QaNU3PGKMIZMPJWvBfzaj0=";
   };
 
   propagatedBuildInputs = [
@@ -48,6 +47,7 @@ buildDunePackage rec {
     cstruct-unix
     cmdliner
     fmt
+    mirage-mtime
   ];
 
   meta = with lib; {
