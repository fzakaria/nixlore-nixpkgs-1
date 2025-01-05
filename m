From: "Matias Zwinger" <matias@zwinger.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] posy-cursors: update license
Date: Sun, 05 Jan 2025 15:53:54 +0000
Message-ID: <371163.patch.58b4599c6bc6@nixpkgs.nixlore.dev>
In-Reply-To: <371163@nixpkgs.nixlore.dev>
References: <371163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371163/commits/58b4599c6bc684291eb54d08e95453ea2c4ec174
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/posy-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/posy-cursors/package.nix b/pkgs/by-name/po/posy-cursors/package.nix
index 3e1e4ce8c2c7..1b1a384b71c6 100644
--- a/pkgs/by-name/po/posy-cursors/package.nix
+++ b/pkgs/by-name/po/posy-cursors/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Posy's Improved Cursors for Linux";
     homepage = "https://github.com/simtrami/posy-improved-cursor-linux";
     platforms = platforms.unix;
-    license = licenses.unfree;
+    license = licenses.cc-by-nc-40;
     maintainers = with maintainers; [ mkez ];
   };
 }
