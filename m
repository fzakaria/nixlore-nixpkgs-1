From: "whipplash" <mattsnoopy2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixfmt
Date: Sun, 06 Oct 2024 20:38:34 +0000
Message-ID: <346943.patch.a1093c9709ee@nixpkgs.nixlore.dev>
In-Reply-To: <346943@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943/commits/a1093c9709ee6fd1ead81de374cdbacb33663b0f
X-GitHub-Login: mkenkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sarasa-term-nerdfont/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
index 5a350920a9c7..115d0fa8afcf 100644
--- a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
+++ b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
@@ -24,9 +24,9 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "Font based on Sarasa Term SC font.";
-    longDescription = "Sarasa Term SC Nerd font is based on Sarasa Term SC font. Nerd fonts 
-    patch program is modified, Nerd fonts is merged into Sarasa Term SC by this program, 
-    and then some post-processing is done to form the final font. 
+    longDescription = "Sarasa Term SC Nerd font is based on Sarasa Term SC font. Nerd fonts
+    patch program is modified, Nerd fonts is merged into Sarasa Term SC by this program,
+    and then some post-processing is done to form the final font.
 
     This font is especially suitable for Simplified Chinese users to use in terminal or code editor.";
     homepage = "https://github.com/laishulu/Sarasa-Term-SC-Nerd";
