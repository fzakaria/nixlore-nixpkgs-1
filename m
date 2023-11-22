From: "Eden Krasnopolsky" <35879078+edenkras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/misc/rofi-blocks/default.nix
Date: Wed, 22 Nov 2023 00:02:08 +0000
Message-ID: <269086.patch.a989961de594@nixpkgs.nixlore.dev>
In-Reply-To: <269086@nixpkgs.nixlore.dev>
References: <269086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269086/commits/a989961de594365e7e7c3010deed484564797d9f
X-GitHub-Login: edenkras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/misc/rofi-blocks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi-blocks/default.nix b/pkgs/applications/misc/rofi-blocks/default.nix
index ea1c78ed49d9..f36f6b37acc5 100644
--- a/pkgs/applications/misc/rofi-blocks/default.nix
+++ b/pkgs/applications/misc/rofi-blocks/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Rofi modi that allows controlling rofi content through communication with an external program";
     homepage = "https://github.com/OmarCastro/rofi-blocks";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ edenkras ];
     platforms = platforms.linux;
   };
