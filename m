From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vfkit: use apple-sdk_15
Date: Fri, 28 Mar 2025 08:57:06 +0000
Message-ID: <393937.patch.b9c2050d4cdf@nixpkgs.nixlore.dev>
In-Reply-To: <393937@nixpkgs.nixlore.dev>
References: <393937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393937/commits/b9c2050d4cdf8933a247c4a86de30aa0099624c9
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index c910d9cbb6ae..66deaf161197 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  apple-sdk_14,
+  apple-sdk_15,
   buildGoModule,
   darwin,
   fetchFromGitHub,
@@ -36,7 +36,7 @@ buildGoModule rec {
   ];
 
   buildInputs = [
-    apple-sdk_14
+    apple-sdk_15
   ];
 
   postFixup = ''
