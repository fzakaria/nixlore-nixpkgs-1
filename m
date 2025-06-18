From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] z3: use legacy build by default [25.05 only]
Date: Wed, 18 Jun 2025 06:33:49 +0000
Message-ID: <417755.patch.e0b955e9265a@nixpkgs.nixlore.dev>
In-Reply-To: <417755@nixpkgs.nixlore.dev>
References: <417755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417755/commits/e0b955e9265a32199bab7a97da39e1c76fe7fc9d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index dba0c810ca1a..df1249e3916d 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -17,7 +17,7 @@
   cmake,
   ninja,
   testers,
-  useCmakeBuild ? (!ocamlBindings), # TODO: remove gnu make build once cmake supports ocaml
+  useCmakeBuild ? false, # TODO: remove gnu make build once cmake supports ocaml
   ...
 }:
 
