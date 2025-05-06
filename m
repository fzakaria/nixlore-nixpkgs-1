From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:33 +0000
Message-ID: <404690.patch.a956456b831b@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/a956456b831b24f7fd3b17483d429225b151d2cc
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index bba408464daa..6d585ade3f60 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -4,7 +4,7 @@
   bash,
   coreutils,
   doas,
-  wrapProgram
+  wrapProgram,
 }:
 
 stdenv.mkDerivation rec {
