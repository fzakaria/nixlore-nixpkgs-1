From: =?utf-8?q?R=C3=A9mi_Dupr=C3=A9?= <remi@dupre.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dstask: 0.27 -> 1.0
Date: Sat, 08 Mar 2025 21:15:11 +0000
Message-ID: <388299.patch.2c66f43c6ae1@nixpkgs.nixlore.dev>
In-Reply-To: <388299@nixpkgs.nixlore.dev>
References: <388299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388299/commits/2c66f43c6ae1129fe5430c8b299d0515a18eb8d4
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipping 0.28
---
 pkgs/by-name/ds/dstask/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index 6f384c67a07f..1fe60740b421 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule rec {
   pname = "dstask";
-  version = "0.27";
+  version = "1.0";
 
   nativeBuildInputs = [
     installShellFiles
