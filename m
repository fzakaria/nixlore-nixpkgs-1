From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] papirus-maia-icon-theme: remove usage of with lib
Date: Fri, 27 Jun 2025 19:23:19 +0000
Message-ID: <420617.patch.d4cabb74d346@nixpkgs.nixlore.dev>
In-Reply-To: <420617@nixpkgs.nixlore.dev>
References: <420617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420617/commits/d4cabb74d346b3952a4410b0e6167541db771974
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/papirus-maia-icon-theme/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/icons/papirus-maia-icon-theme/default.nix b/pkgs/data/icons/papirus-maia-icon-theme/default.nix
index 4b39dc549296..aed0efe0c1ac 100644
--- a/pkgs/data/icons/papirus-maia-icon-theme/default.nix
+++ b/pkgs/data/icons/papirus-maia-icon-theme/default.nix
@@ -47,11 +47,11 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Manjaro variation of Papirus icon theme";
     homepage = "https://github.com/Ste74/papirus-maia-icon-theme";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
   };
 }
