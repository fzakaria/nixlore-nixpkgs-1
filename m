From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unicon-lang: update homepage
Date: Sun, 08 Jun 2025 21:16:46 +0000
Message-ID: <415118.patch.bdaec37653d8@nixpkgs.nixlore.dev>
In-Reply-To: <415118@nixpkgs.nixlore.dev>
References: <415118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415118/commits/bdaec37653d87f9d999c69f7169497f8e56b99da
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the old one was invalid
---
 pkgs/by-name/un/unicon-lang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unicon-lang/package.nix b/pkgs/by-name/un/unicon-lang/package.nix
index 92d440d5ac75..81adb07a3c98 100644
--- a/pkgs/by-name/un/unicon-lang/package.nix
+++ b/pkgs/by-name/un/unicon-lang/package.nix
@@ -62,6 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2;
-    homepage = "http://unicon.org";
+    homepage = "http://www.unicon.org";
   };
 })
