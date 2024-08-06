From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] walker: 0.0.88 -> 0.6.7
Date: Tue, 06 Aug 2024 15:09:59 +0000
Message-ID: <332741.patch.36467dc5ab24@nixpkgs.nixlore.dev>
In-Reply-To: <332741@nixpkgs.nixlore.dev>
References: <332741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332741/commits/36467dc5ab2456d669d9a3e54e1d82b6ed99897c
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/abenz1267/walker/compare/v0.0.88...v0.6.7
---
 pkgs/by-name/wa/walker/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 0ca3b3f095ab..982050ed10fc 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -11,16 +11,17 @@
 
 buildGoModule rec {
   pname = "walker";
-  version = "0.0.88";
+  version = "0.6.7";
 
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "walker";
     rev = "v${version}";
-    hash = "sha256-1y4lXKpaNUoxjFJNhGn3e6wn/IPXNqHFeSetfyKoAXE=";
+    hash = "sha256-BuqxodieG5RUSXPkU1tFXiKtweM4uyJV71aIjh7GbVs=";
   };
 
-  vendorHash = "sha256-zDntJ695k8dbwyFXbg9PapWD335MHrWbep1xxzXNIL4=";
+  vendorHash = "sha256-2t6WXQ5XoDtnlhzc96KeJ2cx+8sVS1oy2z3tsIRGq1Y=";
+  subPackages = [ "cmd/walker.go" ];
 
   nativeBuildInputs = [
     pkg-config
