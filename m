From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argbash: update meta.homepage
Date: Fri, 23 May 2025 11:39:17 +0000
Message-ID: <410127.patch.d9234922b0f2@nixpkgs.nixlore.dev>
In-Reply-To: <410127@nixpkgs.nixlore.dev>
References: <410127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410127/commits/d9234922b0f29d612874916df3430d98ce8d1e81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the link in https://github.com/matejak/argbash/commit/48a7252cfe8ef0d43feb944d42a1778986005d43

(cherry picked from commit f05abeb30e74c7293176a4ac68986bef61a06f34)
---
 pkgs/by-name/ar/argbash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argbash/package.nix b/pkgs/by-name/ar/argbash/package.nix
index a3fe1d4026f2..919968346448 100644
--- a/pkgs/by-name/ar/argbash/package.nix
+++ b/pkgs/by-name/ar/argbash/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://argbash.io/";
+    homepage = "https://argbash.dev/";
     description = "Bash argument parsing code generator";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ];
