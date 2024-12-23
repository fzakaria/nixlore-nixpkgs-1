From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libjpeg_turbo: maintainers: drop colemickens
Date: Mon, 23 Dec 2024 19:01:38 +0000
Message-ID: <367728.patch.63c3579ead54@nixpkgs.nixlore.dev>
In-Reply-To: <367728@nixpkgs.nixlore.dev>
References: <367728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367728/commits/63c3579ead54a4242385e4e2c17555f56a1f7e4d
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index b991a63951fe..26baf7f7ed5c 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -127,7 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with maintainers; [
       vcunat
-      colemickens
       kamadorueda
     ];
     platforms = platforms.all;
