From: "summersamara" <126388106+summersamara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] update supported platforms
Date: Sun, 14 Jul 2024 18:27:52 +0000
Message-ID: <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/aef0614650a9efacb8ca8fe86ee24504199632f4
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index 3e374ae7d997..d4665c986fac 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation {
     license = licenses.wtfpl;
     maintainers = with maintainers; [ erictapen ];
     mainProgram = "hexdiff";
-    platforms = platforms.all;
+    platforms = platforms.unix;
   };
 }
