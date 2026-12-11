From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rounded-mgenplus: fix __structuredAttrs attribute
Date: Fri, 11 Dec 2026 23:05:52 +0000
Message-ID: <601079.patch.44a4995ffc98@nixpkgs.nixlore.dev>
In-Reply-To: <601079@nixpkgs.nixlore.dev>
References: <601079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601079/commits/44a4995ffc981c2f23e38b719bf29566ea5c7905
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rounded-mgenplus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
index 21f5aaefb640..cdc62f8417d6 100644
--- a/pkgs/by-name/ro/rounded-mgenplus/package.nix
+++ b/pkgs/by-name/ro/rounded-mgenplus/package.nix
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  __srtucturedAttrs = true;
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
