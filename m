From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] notion: add NotAShelf to maintainers
Date: Wed, 23 Apr 2025 14:35:09 +0000
Message-ID: <401134.patch.ea909ef08ee0@nixpkgs.nixlore.dev>
In-Reply-To: <401134@nixpkgs.nixlore.dev>
References: <401134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401134/commits/ea909ef08ee059f6cfbfa7e39d00326dbeabd91b
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 9e4d70eb6ac7..47621d626d88 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       jfb
       raboof
+      NotAShelf
     ];
     platforms = lib.platforms.linux;
   };
