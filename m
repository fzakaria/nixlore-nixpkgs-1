From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] curl: add Scrumplex to maintainers
Date: Sun, 23 Feb 2025 15:58:44 +0000
Message-ID: <384543.patch.b1c69a858f75@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/b1c69a858f75e1eb3706361d88967fd49ec7f489
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 4608f17aa64c42756c12d751da6ffacf90d98c19)
---
 pkgs/by-name/cu/curlMinimal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 09a67f31b9cf..88131a86ad16 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -217,7 +217,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command line tool for transferring files with URL syntax";
     homepage    = "https://curl.se/";
     license = lib.licenses.curl;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = with lib.maintainers; [ lovek323 Scrumplex ];
     platforms = lib.platforms.all;
     # Fails to link against static brotli or gss
     broken = stdenv.hostPlatform.isStatic && (brotliSupport || gssSupport);
