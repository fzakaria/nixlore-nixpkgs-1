From: "testplayername" <3506273+testplayername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add missing `meta.mainProgram` to `treefmt`
Date: Wed, 21 Feb 2024 01:22:11 +0000
Message-ID: <290327.patch.32da55e34576@nixpkgs.nixlore.dev>
In-Reply-To: <290327@nixpkgs.nixlore.dev>
References: <290327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290327/commits/32da55e3457694b1d8ee0fa41b517508de1b0601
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
