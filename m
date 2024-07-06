From: "Victor Mignot" <root@victormignot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] systemc: Drop victormignot as maintainer
Date: Sat, 06 Jul 2024 19:16:24 +0000
Message-ID: <325101.patch.e5bc541c0ce2@nixpkgs.nixlore.dev>
In-Reply-To: <325101@nixpkgs.nixlore.dev>
References: <325101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325101/commits/e5bc541c0ce27d27ef645f7b0242b5b16374771c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/systemc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/systemc/default.nix b/pkgs/applications/science/electronics/systemc/default.nix
index 8e47ef960656..089ccd85c033 100644
--- a/pkgs/applications/science/electronics/systemc/default.nix
+++ b/pkgs/applications/science/electronics/systemc/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://systemc.org/";
     license     = licenses.asl20;
     platforms   = platforms.unix;
-    maintainers = with maintainers; [ victormignot amiloradovsky ];
+    maintainers = with maintainers; [ amiloradovsky ];
   };
 }
