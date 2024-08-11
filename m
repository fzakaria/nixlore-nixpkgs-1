From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] castxml: abandon maintenance
Date: Sun, 11 Aug 2024 16:05:31 +0000
Message-ID: <333937.patch.d45e8e6ecac8@nixpkgs.nixlore.dev>
In-Reply-To: <333937@nixpkgs.nixlore.dev>
References: <333937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333937/commits/d45e8e6ecac8de8290c3d8fecde5e8ee910f97e7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the incidents from @ghost at https://github.com/NixOS/nixpkgs/pull/311950,
I do not feel well about the weariful, boring and unworthy work of keeping this
package for free.
---
 pkgs/by-name/ca/castxml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index ec1710b7071f..88cbbec87c6d 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C-family Abstract Syntax Tree XML Output";
     license = lib.licenses.asl20;
     mainProgram = "castxml";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
