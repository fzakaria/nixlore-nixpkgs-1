From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] git-sync: replace `git` with `gitMinimal`
Date: Thu, 26 Jun 2025 16:48:01 +0000
Message-ID: <420280.patch.10c1d20f48e0@nixpkgs.nixlore.dev>
In-Reply-To: <420280@nixpkgs.nixlore.dev>
References: <420280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420280/commits/10c1d20f48e00411fdacb0f40d80dd9e09610898
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 99a88571d426..5f0f274d88ea 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   coreutils,
   fswatch,
-  git,
+  gitMinimal,
   gnugrep,
   gnused,
   makeBinaryWrapper,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
         [
           coreutils
           fswatch
-          git
+          gitMinimal
           gnugrep
           gnused
         ]
