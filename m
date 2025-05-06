From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] Update pkgs/by-name/do/doas-keepenv/package.nix
Date: Tue, 06 May 2025 17:25:39 +0000
Message-ID: <404690.patch.5a05d85ec347@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/5a05d85ec347a477edc77fd929e7142184a76948
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/do/doas-keepenv/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index c447ebf7b962..4828b4b0fedf 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -18,13 +18,10 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    bash
-    coreutils
     doas
   ];
 
   nativeBuildInputs = [
-    coreutils
     makeWrapper
   ];
 
