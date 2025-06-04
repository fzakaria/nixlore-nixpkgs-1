From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: replace `git` with `gitMinimal`
Date: Wed, 04 Jun 2025 19:56:32 +0000
Message-ID: <414034.patch.a395e1ac6dd1@nixpkgs.nixlore.dev>
In-Reply-To: <414034@nixpkgs.nixlore.dev>
References: <414034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414034/commits/a395e1ac6dd1ce7f7ea3636d9d11057a168ead5c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index f01f4ae94198..e91fdd85ce5f 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
-  git,
+  gitMinimal,
   gnupg,
   openssh,
   buildPackages,
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     gnupg
     openssh
   ];
