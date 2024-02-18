From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: add frlan as maintainer
Date: Sun, 18 Feb 2024 10:51:50 +0000
Message-ID: <289723.patch.bfdbb6cf725c@nixpkgs.nixlore.dev>
In-Reply-To: <289723@nixpkgs.nixlore.dev>
References: <289723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289723/commits/bfdbb6cf725c5a0d0d12d1976cf6a2a372ee7ad0
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/homebank/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
index e8616cfef80f..a5f0b90095e7 100644
--- a/pkgs/applications/office/homebank/default.nix
+++ b/pkgs/applications/office/homebank/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     description = "Free, easy, personal accounting for everyone";
     homepage = "https://www.gethomebank.org";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ pSub ];
+    maintainers = with maintainers; [ pSub frlan ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
