From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mxt-app: maintainers: drop colemickens
Date: Mon, 23 Dec 2024 19:01:36 +0000
Message-ID: <367728.patch.5dadb1771ada@nixpkgs.nixlore.dev>
In-Reply-To: <367728@nixpkgs.nixlore.dev>
References: <367728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367728/commits/5dadb1771adac52820620020dc8cab55a8bc5c98
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mx/mxt-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mx/mxt-app/package.nix b/pkgs/by-name/mx/mxt-app/package.nix
index 39a51680028f..2ad09e7bd659 100644
--- a/pkgs/by-name/mx/mxt-app/package.nix
+++ b/pkgs/by-name/mx/mxt-app/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "Command line utility for Atmel maXTouch devices";
     homepage = "https://github.com/atmel-maxtouch/mxt-app";
     license = licenses.bsd2;
-    maintainers = [ maintainers.colemickens ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "mxt-app";
   };
