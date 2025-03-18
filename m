From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] crocoddyl: 3.0.0 -> 3.0.1
Date: Tue, 18 Mar 2025 10:43:58 +0000
Message-ID: <390922.patch.db6874713aff@nixpkgs.nixlore.dev>
In-Reply-To: <390922@nixpkgs.nixlore.dev>
References: <390922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390922/commits/db6874713affebd5a7a0e932b05c9c8453c97985
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/loco-3d/crocoddyl/compare/refs/tags/v3.0.0...v3.0.1
---
 pkgs/by-name/cr/crocoddyl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index f4cab7ae2ba3..efa08423defd 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crocoddyl";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "loco-3d";
     repo = "crocoddyl";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-oWcclzzuswiR1SaQJd6GnMltJ2vgt7AgJPT0FJzD1Gs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eUH9fMhuIUp5kuDKNo4B8iJ3JlMIqv7wX6meOpyPTJk=";
   };
 
   outputs = [
