From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rush: add c4f3z1n as a maintainer
Date: Wed, 26 Mar 2025 15:02:17 +0000
Message-ID: <393406.patch.c4eca4b00d65@nixpkgs.nixlore.dev>
In-Reply-To: <393406@nixpkgs.nixlore.dev>
References: <393406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393406/commits/c4eca4b00d65689757f095ced24ca7be2c9412d4
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rush/package.nix b/pkgs/by-name/ru/rush/package.nix
index 0c4bea374c00..0efa21b7f8fb 100644
--- a/pkgs/by-name/ru/rush/package.nix
+++ b/pkgs/by-name/ru/rush/package.nix
@@ -45,9 +45,11 @@ stdenv.mkDerivation rec {
 
     homepage = "https://www.gnu.org/software/rush/";
     license = lib.licenses.gpl3Plus;
-
-    maintainers = [ ];
     platforms = lib.platforms.all;
+
+    maintainers = with lib.maintainers; [
+      c4f3z1n
+    ];
   };
 
   passthru = {
