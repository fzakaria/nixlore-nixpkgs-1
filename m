From: "asciicow" <16276564+asciicow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naps2: change tesseract permissions
Date: Sat, 14 Jun 2025 19:37:07 +0000
Message-ID: <416780.patch.c11a4754964c@nixpkgs.nixlore.dev>
In-Reply-To: <416780@nixpkgs.nixlore.dev>
References: <416780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416780/commits/c11a4754964cb9c6c16a2d682d2dbd41e1686b6e
X-GitHub-Login: asciicow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naps2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index d77a05a479ac..ec2ac469f0f5 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -60,6 +60,7 @@ buildDotnetModule rec {
     install -D NAPS2.Lib/Icons/scanner-64-rev2.png $out/share/icons/hicolor/64x64/apps/com.naps2.Naps2.png
     install -D NAPS2.Lib/Icons/scanner-72-rev1.png $out/share/icons/hicolor/72x72/apps/com.naps2.Naps2.png
     install -D NAPS2.Lib/Icons/scanner-128.png $out/share/icons/hicolor/128x128/apps/com.naps2.Naps2.png
+    chmod +x $out/lib/naps2/_linux/tesseract
   '';
 
   meta = {
