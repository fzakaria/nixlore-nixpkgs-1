From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.owl-base: add aarch64 to platforms
Date: Wed, 19 Mar 2025 18:22:57 +0000
Message-ID: <391349.patch.4e80fc3c151b@nixpkgs.nixlore.dev>
In-Reply-To: <391349@nixpkgs.nixlore.dev>
References: <391349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391349/commits/4e80fc3c151bfcc7c0ac455ece10dc948ed52fc3
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 1.2, Owl supports ARM.
---
 pkgs/development/ocaml-modules/owl-base/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/owl-base/default.nix b/pkgs/development/ocaml-modules/owl-base/default.nix
index 3efb1bf546a1..d46a76987712 100644
--- a/pkgs/development/ocaml-modules/owl-base/default.nix
+++ b/pkgs/development/ocaml-modules/owl-base/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
     description = "Numerical computing library for Ocaml";
     homepage = "https://ocaml.xyz";
     changelog = "https://github.com/owlbarn/owl/releases";
-    platforms = platforms.x86_64;
+    platforms = platforms.x86_64 ++ platforms.aarch64;
     maintainers = [ maintainers.bcdarwin ];
     license = licenses.mit;
   };
