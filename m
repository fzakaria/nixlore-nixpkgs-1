From: "flakeuser" <2792697+Jdogzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: add post-4.9.7 commits
Date: Mon, 23 Jun 2025 01:15:30 +0000
Message-ID: <419139.patch.dafba563755c@nixpkgs.nixlore.dev>
In-Reply-To: <419139@nixpkgs.nixlore.dev>
References: <419139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419139/commits/dafba563755c1225bb95ba705e386ba386e8ea23
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickemu/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index fcbc23b9bdf1..54d3c610351e 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -58,13 +58,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickemu";
-  version = "4.9.7";
+  version = "4.9.7-unstable-2025-06-17";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
-    rev = finalAttrs.version;
-    hash = "sha256-sCoCcN6950pH33bRZsLoLc1oSs5Qfpj9Bbywn/uA6Bc=";
+    rev = "9f90d46ea195d62a8b84c6dd45ea5b1443bb3e46";
+    hash = "sha256-M5/EIzh19VlxQ5yTEvupCa5j/PvyqBx7/WqXJ9319oo=";
   };
 
   postPatch = ''
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Quickly create and run optimised Windows, macOS and Linux virtual machines";
     homepage = "https://github.com/quickemu-project/quickemu";
-    changelog = "https://github.com/quickemu-project/quickemu/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/quickemu-project/quickemu/commits/master/?since=2024-12-30&until=2025-06-17";
     mainProgram = "quickemu";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
