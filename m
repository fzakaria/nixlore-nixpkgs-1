From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frog-protocols: 0.01-unstable-2024-09-25 -> 0.01
Date: Sat, 30 Nov 2024 15:55:00 +0000
Message-ID: <360471.patch.c9df161bde80@nixpkgs.nixlore.dev>
In-Reply-To: <360471@nixpkgs.nixlore.dev>
References: <360471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360471/commits/c9df161bde80fd451f65fc5c0b7ada77683a3290
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frog-protocols/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
index e9bc5e87fe79..5d9cea614e2d 100644
--- a/pkgs/by-name/fr/frog-protocols/package.nix
+++ b/pkgs/by-name/fr/frog-protocols/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frog-protocols";
-  version = "0.01-unstable-2024-09-25";
+  version = "0.01";
 
   src = fetchFromGitHub {
     owner = "misyltoad";
