From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/fontconfig/make-fonts-conf.nix
Date: Tue, 26 Mar 2024 15:17:27 +0000
Message-ID: <299220.patch.fb59ea272a5d@nixpkgs.nixlore.dev>
In-Reply-To: <299220@nixpkgs.nixlore.dev>
References: <299220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299220/commits/fb59ea272a5d58802cde939f57d9a45299d8ad9c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincenzo Mantova <1962985+xworld21@users.noreply.github.com>
---
 pkgs/development/libraries/fontconfig/make-fonts-conf.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index f8938df9b86f..08efe44c73d7 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -3,7 +3,8 @@
 {
   # an array of fonts, e.g. `[ pkgs.dejavu_fonts.minimal ]`
 
-  fontDirectories
+  fontconfig ? fontconfig
+,  fontDirectories
   , impureFontDirectories ? [
     # nix user profile
     "~/.nix-profile/lib/X11/fonts" "~/.nix-profile/share/fonts"
