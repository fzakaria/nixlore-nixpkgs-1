From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ted: fix homepage
Date: Tue, 03 Jun 2025 01:33:05 +0000
Message-ID: <413439.patch.86710a779c0c@nixpkgs.nixlore.dev>
In-Reply-To: <413439@nixpkgs.nixlore.dev>
References: <413439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413439/commits/86710a779c0cb90c2a844055c693856e78cfc110
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/ted/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index a626f8812265..eaa5c5a373d8 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
       MS-Word. Additionally, Ted also is an RTF to PostScript and an RTF to
       Acrobat PDF converter.
     '';
-    homepage = "https://nllgg.nl/Ted/";
+    homepage = "https://ftp.nluug.nl/pub/editors/ted/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ obadz ];
