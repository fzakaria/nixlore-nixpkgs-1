From: "Eden Krasnopolsky" <35879078+edenkras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/rofi-blocks/default.nix
Date: Wed, 22 Nov 2023 00:02:09 +0000
Message-ID: <269086.patch.ba139707c9be@nixpkgs.nixlore.dev>
In-Reply-To: <269086@nixpkgs.nixlore.dev>
References: <269086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269086/commits/ba139707c9be53a0edc4647d26a739d8ceccf86a
X-GitHub-Login: edenkras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/misc/rofi-blocks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi-blocks/default.nix b/pkgs/applications/misc/rofi-blocks/default.nix
index f36f6b37acc5..b1825a581a53 100644
--- a/pkgs/applications/misc/rofi-blocks/default.nix
+++ b/pkgs/applications/misc/rofi-blocks/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "OmarCastro";
     repo = "rofi-blocks";
     rev = "0a2ba561aa9a31586c0bc8203f8836a18a1f664e";
-    sha256 = "sha256-U955hzd55xiV5XdQ18iUIwNLn2JrvuHsItgUSf6ww58=";
+    hash = "sha256-U955hzd55xiV5XdQ18iUIwNLn2JrvuHsItgUSf6ww58=";
   };
 
   patches = [
