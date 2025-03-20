From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] hunspell: update upstream URLs
Date: Thu, 20 Mar 2025 20:37:16 +0000
Message-ID: <391655.patch.28a6a6b76363@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/28a6a6b76363c277c07a2533f21b02348f1a9bcc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im guessing these were moved over along with the repo at some point.
regardless, everything seems to be on github now
---
 pkgs/development/libraries/hunspell/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index 5b6a5c513c4a..45b7105a4ef3 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -86,7 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
             ~/Library/Spelling or /Library/Spelling for spell checking),
         * Delphi, Java (JNA, JNI), Perl, .NET, Python, Ruby ([1], [2]), UNO.
     '';
-    homepage = "https://hunspell.sourceforge.net";
+    homepage = "http://hunspell.github.io/";
+    changelog = "https://github.com/hunspell/hunspell/releases/tag/${finalAttrs.src.rev}";
     license = with lib.licenses; [
       gpl2
       lgpl21
