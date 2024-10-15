From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fceux: 2.6.6-unstable-2024-01-19 -> 2.6.6-unstable-2024-06-09
Date: Tue, 15 Oct 2024 01:16:31 +0000
Message-ID: <348653.patch.34ab01c663ad@nixpkgs.nixlore.dev>
In-Reply-To: <348653@nixpkgs.nixlore.dev>
References: <348653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348653/commits/34ab01c663ad9918e68e73b53e8e047e813c37ce
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fceux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 8fd0b924edf0..c0355e9e30ec 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.6.6-unstable-2024-01-19";
+  version = "2.6.6-unstable-2024-06-09";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
-    rev = "2fce5ffe745bb89be471e450d9cd6284cd5614d9";
-    hash = "sha256-5uUTw7ZkmBrGuntSQFNAp1Xz69ANmmIxNGd0/enPoW8=";
+    rev = "f980ec2bc7dc962f6cd76b9ae3131f2eb902c9e7";
+    hash = "sha256-baAjrTzRp61Lw1p5axKJ97PuFiuBNQewXrlN0s8o7us=";
   };
 
   nativeBuildInputs = [
