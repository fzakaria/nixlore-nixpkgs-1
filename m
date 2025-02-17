From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptouch-print: enable build on unix
Date: Mon, 17 Feb 2025 19:34:23 +0000
Message-ID: <382905.patch.6b11e89c58f3@nixpkgs.nixlore.dev>
In-Reply-To: <382905@nixpkgs.nixlore.dev>
References: <382905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382905/commits/6b11e89c58f3d6e7992b8666c7fd4f6697506fe7
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this on aarch64-darwin with an PT-P710BT
---
 pkgs/by-name/pt/ptouch-print/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index 2a4088e25a1c..562e1ab7ad7e 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     mainProgram = "ptouch-print";
     maintainers = with maintainers; [ shamilton ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
