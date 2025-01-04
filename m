From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] gst: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:22 +0000
Message-ID: <370895.patch.375f99903358@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/375f99903358a306b9ff61f65facad3817b5bba2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gst/package.nix b/pkgs/by-name/gs/gst/package.nix
index ac906d3003f9..e0411e873b4c 100644
--- a/pkgs/by-name/gs/gst/package.nix
+++ b/pkgs/by-name/gs/gst/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   ghq,
 }:
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   doCheck = false;
 
   nativeBuildInputs = [
-    git
+    gitMinimal
     ghq
   ];
 
