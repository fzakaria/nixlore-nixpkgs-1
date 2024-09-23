From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] httplib: remove aidalgol from maintainers
Date: Mon, 23 Sep 2024 13:42:56 +0000
Message-ID: <343963.patch.aede8e062ccc@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/aede8e062ccc294a87a48c3df4f9eb526bec8dd4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By their own request.
---
 pkgs/by-name/ht/httplib/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
index bead3f3a9c21..7b5c7b0f68e2 100644
--- a/pkgs/by-name/ht/httplib/package.nix
+++ b/pkgs/by-name/ht/httplib/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       AndersonTorres
-      aidalgol
     ];
     platforms = lib.platforms.all;
   };
