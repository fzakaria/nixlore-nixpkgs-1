From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] hunspell: update upstream URLs
Date: Sat, 15 Mar 2025 22:52:56 +0000
Message-ID: <390242.patch.e9ca04d1a27b@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/e9ca04d1a27bd3ee2e5f2d4a537c0d33f6ed10cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im guessing these were moved over along with the repo at some point.
regardless, everything seems to be on github now

(cherry picked from commit 28a6a6b76363c277c07a2533f21b02348f1a9bcc)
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
