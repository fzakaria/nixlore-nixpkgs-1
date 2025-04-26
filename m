From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: 0.11.0 -> 0.11.1
Date: Sat, 26 Apr 2025 18:33:30 +0000
Message-ID: <402095.patch.ff32164fa13f@nixpkgs.nixlore.dev>
In-Reply-To: <402095@nixpkgs.nixlore.dev>
References: <402095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402095/commits/ff32164fa13f690f9bc4a5ec42e89fe05e68f509
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/neovim/neovim/compare/refs/tags/v0.11.0...refs/tags/v0.11.1

Changelog: https://github.com/neovim/neovim/releases/tag/v0.11.1
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 17b81bcf130f..520233ca23e9 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "neovim-unwrapped";
-    version = "0.11.0";
+    version = "0.11.1";
 
     __structuredAttrs = true;
 
@@ -103,7 +103,7 @@ stdenv.mkDerivation (
       owner = "neovim";
       repo = "neovim";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-UVMRHqyq3AP9sV79EkPUZnVkj0FpbS+XDPPOppp2yFE=";
+      hash = "sha256-kJvKyNjpqIKa5aBi62jHTCb1KxQ4YgYtBh/aNYZSeO8=";
     };
 
     patches = [
