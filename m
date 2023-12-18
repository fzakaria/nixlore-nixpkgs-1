From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lilypod-with-fonts: add missing fonts' directory
Date: Mon, 18 Dec 2023 23:46:45 +0000
Message-ID: <275300.patch.d3ee01357620@nixpkgs.nixlore.dev>
In-Reply-To: <275300@nixpkgs.nixlore.dev>
References: <275300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275300/commits/d3ee01357620a3b0d7eec68a2622ccbcfda8869f
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/fonts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/lilypond/fonts.nix b/pkgs/misc/lilypond/fonts.nix
index a23f7125f385..b624498f0920 100644
--- a/pkgs/misc/lilypond/fonts.nix
+++ b/pkgs/misc/lilypond/fonts.nix
@@ -26,7 +26,7 @@ let
         done
 
         install -m755 -d "$fontsdir/svg"
-        for font in svg/**.{svg,woff}; do
+        for font in {svg,woff}/**.{svg,woff}; do
           install -Dt "$fontsdir/svg" -m644 "$font"
         done
       '';
