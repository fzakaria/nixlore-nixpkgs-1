From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haguichi: nixfmt
Date: Thu, 05 Dec 2024 22:38:23 +0000
Message-ID: <362227.patch.0e8a27ece5bc@nixpkgs.nixlore.dev>
In-Reply-To: <362227@nixpkgs.nixlore.dev>
References: <362227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362227/commits/0e8a27ece5bcc5ec833560b3b050389af6900784
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/haguichi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/haguichi/default.nix b/pkgs/tools/networking/haguichi/default.nix
index b9d07e66b709..a0d8c78ba100 100644
--- a/pkgs/tools/networking/haguichi/default.nix
+++ b/pkgs/tools/networking/haguichi/default.nix
@@ -59,7 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Graphical frontend for Hamachi on Linux";
     mainProgram = "haguichi";
     homepage = "https://haguichi.net/";
-    changelog = "https://haguichi.net/news/release${lib.strings.replaceStrings ["."] [""] finalAttrs.version}";
+    changelog = "https://haguichi.net/news/release${
+      lib.strings.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ OPNA2608 ];
