From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] stellar-core: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:06 +0000
Message-ID: <370895.patch.d3826bcd89eb@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/d3826bcd89eb68be63e288b6dfae192353b4cab4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stellar-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 930efaa35dc6..a92100844a10 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   flex,
-  git,
+  gitMinimal,
   lib,
   libtool,
   libunwind,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     automake
     autoconf
-    git
+    gitMinimal
     libtool
     pkg-config
     ripgrep
