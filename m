From: "Noud Jaspers" <noud@collateral.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex: remove openssl from nativeBuildInputs
Date: Mon, 07 Jul 2025 12:46:23 +0000
Message-ID: <423191.patch.92b2f6bee1c1@nixpkgs.nixlore.dev>
In-Reply-To: <423191@nixpkgs.nixlore.dev>
References: <423191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423191/commits/92b2f6bee1c1a26eb1585e0d9e5709e88c1c5ad5
X-GitHub-Login: noudjuhhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index c9e4a59a0ca3..38f7e5f5a2fc 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -25,10 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    openssl
   ];
   buildInputs = [
-    openssl.dev
+    openssl
   ];
 
   checkFlags = [
