From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unbound: add Scrumplex to maintainers
Date: Fri, 25 Apr 2025 21:18:58 +0000
Message-ID: <401888.patch.4eecf80f20e2@nixpkgs.nixlore.dev>
In-Reply-To: <401888@nixpkgs.nixlore.dev>
References: <401888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401888/commits/4eecf80f20e29e924715d10cc4b493c01c824ce0
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/un/unbound/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index a91611b20089..2eed024d722e 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -213,7 +213,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Validating, recursive, and caching DNS resolver";
     license = licenses.bsd3;
     homepage = "https://www.unbound.net";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scrumplex ];
     platforms = platforms.unix ++ platforms.windows;
   };
 })
