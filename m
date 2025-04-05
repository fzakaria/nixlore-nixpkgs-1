From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sigil: update license
Date: Sat, 05 Apr 2025 14:22:50 +0000
Message-ID: <396355.patch.1d0a149c5c25@nixpkgs.nixlore.dev>
In-Reply-To: <396355@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355/commits/1d0a149c5c259b3e0f554248a03edd3876d84918
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sigil/package.nix b/pkgs/by-name/si/sigil/package.nix
index 0837c0e1aa25..9fdb16fe57a7 100644
--- a/pkgs/by-name/si/sigil/package.nix
+++ b/pkgs/by-name/si/sigil/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Free, open source, multi-platform ebook (ePub) editor";
     homepage = "https://github.com/Sigil-Ebook/Sigil/";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ prince213 ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "sigil";
