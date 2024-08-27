From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wasmer: 4.3.5 -> 4.3.6
Date: Tue, 27 Aug 2024 11:42:58 +0000
Message-ID: <337692.patch.b748370e8991@nixpkgs.nixlore.dev>
In-Reply-To: <337692@nixpkgs.nixlore.dev>
References: <337692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337692/commits/b748370e899135672dfb4eb4495e9b599ae8f53c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wasmerio/wasmer/compare/refs/tags/v4.3.5...v4.3.6
---
 pkgs/development/interpreters/wasmer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index 64ff6306d2ee..6fd3042f3097 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmer";
-  version = "4.3.5";
+  version = "4.3.6";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-hEhU3o/SLHWV9zmgCtW+7K/2ev+oGAnrZmlyNtoeSV4=";
+    hash = "sha256-EAukoZja1lI+6LApLaKLduX/lMxB1reShYxfOMHEyRE=";
   };
 
-  cargoHash = "sha256-xyR5pnwMGE5K4o7X0Q2JEervSgR5LK1vqpOa3Mm6xkU=";
+  cargoHash = "sha256-o+q4dqy6Hl1eCoDgNBcPeaPcJwvYP1SAnGIHeDhmzAc=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
