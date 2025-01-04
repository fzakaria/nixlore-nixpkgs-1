From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] gitstatus: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:00 +0000
Message-ID: <370895.patch.3c05d6b61bf6@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/3c05d6b61bf6d21708590c0be2dc538c27bbfa72
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitstatus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
index d0eab16e0dec..6be2cb9f6f0f 100644
--- a/pkgs/by-name/gi/gitstatus/package.nix
+++ b/pkgs/by-name/gi/gitstatus/package.nix
@@ -3,7 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   zsh,
   zlib,
   runtimeShell,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
   # command ran successfully. This tests the binary itself and the zsh
   # integration.
   nativeInstallCheckInputs = [
-    git
+    gitMinimal
     zsh
   ];
   doInstallCheck = true;
