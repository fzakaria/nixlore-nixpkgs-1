From: "testplayername" <3506273+testplayername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: Add missing `meta.mainProgram`
Date: Wed, 21 Feb 2024 01:31:05 +0000
Message-ID: <290331.patch.563bae15e3f0@nixpkgs.nixlore.dev>
In-Reply-To: <290331@nixpkgs.nixlore.dev>
References: <290331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290331/commits/563bae15e3f0e92416d2d672291b3030eedc480c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/treefmt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/treefmt/default.nix b/pkgs/development/tools/treefmt/default.nix
index 408272796d70..48fc4b44962e 100644
--- a/pkgs/development/tools/treefmt/default.nix
+++ b/pkgs/development/tools/treefmt/default.nix
@@ -17,5 +17,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/numtide/treefmt";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.zimbatm ];
+    mainProgram = "treefmt";
   };
 }
