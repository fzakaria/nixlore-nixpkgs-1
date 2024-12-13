From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frog-protocols: 0.01-unstable-2024-09-25 -> 0.01
Date: Fri, 13 Dec 2024 05:14:18 +0000
Message-ID: <364798.patch.57afae0d96ac@nixpkgs.nixlore.dev>
In-Reply-To: <364798@nixpkgs.nixlore.dev>
References: <364798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364798/commits/57afae0d96ac734ef295e9fb9e63db0f0374ce42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frog-protocols/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
index 0219d0461ff5..d8a8b357dd88 100644
--- a/pkgs/by-name/fr/frog-protocols/package.nix
+++ b/pkgs/by-name/fr/frog-protocols/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frog-protocols";
-  version = "0.01-unstable-2024-09-25";
+  version = "0.01";
 
   src = fetchFromGitHub {
     owner = "misyltoad";
