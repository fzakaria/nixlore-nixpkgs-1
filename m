From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.owee: 0.7 -> 0.8
Date: Sun, 16 Feb 2025 01:46:21 +0000
Message-ID: <382464.patch.d795cc737951@nixpkgs.nixlore.dev>
In-Reply-To: <382464@nixpkgs.nixlore.dev>
References: <382464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382464/commits/d795cc73795144e9b2a4715b8c06ae928771b278
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/owee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/owee/default.nix b/pkgs/development/ocaml-modules/owee/default.nix
index 9f61ee89d322..7807eeb23852 100644
--- a/pkgs/development/ocaml-modules/owee/default.nix
+++ b/pkgs/development/ocaml-modules/owee/default.nix
@@ -7,11 +7,11 @@
 buildDunePackage rec {
   minimalOCamlVersion = "4.06";
   pname = "owee";
-  version = "0.7";
+  version = "0.8";
 
   src = fetchurl {
     url = "https://github.com/let-def/owee/releases/download/v${version}/owee-${version}.tbz";
-    hash = "sha256-9FXcmddHg5mk5UWgYd4kTPOLOY/p6A/OBuvfas4elUA=";
+    hash = "sha256-YsTRsm12iy52LfM3MF90mf9cy4JoGWelqxJlI/vPs9A=";
   };
 
   meta = with lib; {
