From: "Noa Virellia" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sqlitestudio: specify the license more precisely as gpl3only rather than gpl3
Date: Wed, 04 Jun 2025 01:29:09 +0000
Message-ID: <413765.patch.939e7073d3de@nixpkgs.nixlore.dev>
In-Reply-To: <413765@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765/commits/939e7073d3de41207f79c5d408c4478550454fee
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitestudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
index 03069aeeec0b..7131d99b8fd4 100644
--- a/pkgs/by-name/sq/sqlitestudio/package.nix
+++ b/pkgs/by-name/sq/sqlitestudio/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Free, open source, multi-platform SQLite database manager";
     homepage = "https://sqlitestudio.pl/";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     mainProgram = "sqlitestudio";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ asterismono ];
