From: "Andrey" <34392986+TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] Update pkgs/by-name/ro/rogauracore/package.nix
Date: Wed, 03 Jan 2024 21:07:20 +0000
Message-ID: <278570.patch.adfe875b3ee1@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/adfe875b3ee1d521823033b7659d45e67601cebc
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/ro/rogauracore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
index 4ab14c6e4475..8a932e52893b 100644
--- a/pkgs/by-name/ro/rogauracore/package.nix
+++ b/pkgs/by-name/ro/rogauracore/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
     homepage = "https://github.com/wroberts/rogauracore";
-    maintainers = [ "truebad0ur" ];
+    maintainers = with maintainers; [ truebad0ur ];
     licenses = licenses.mit;
     platforms = platforms.linux;
   };
