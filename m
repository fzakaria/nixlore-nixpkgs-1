From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: remove myself from maintainers
Date: Thu, 19 Dec 2024 10:42:18 +0000
Message-ID: <366493.patch.a5e1bbfc203c@nixpkgs.nixlore.dev>
In-Reply-To: <366493@nixpkgs.nixlore.dev>
References: <366493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366493/commits/a5e1bbfc203caace6a58a4d6a0c39b54b8007e2e
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use anydesk anymore.
---
 pkgs/by-name/an/anydesk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 00f6c2354a45..8d818c7c395c 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -145,7 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       shyim
-      cheriimoya
     ];
   };
 })
