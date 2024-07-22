From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qrencode: remove yana and adolfogc from meta.maintainers [orphan]
Date: Mon, 22 Jul 2024 19:59:25 +0000
Message-ID: <329227.patch.b73456538099@nixpkgs.nixlore.dev>
In-Reply-To: <329227@nixpkgs.nixlore.dev>
References: <329227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329227/commits/b73456538099b23edeabe4deeebd4445ea973a6b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrencode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qrencode/default.nix b/pkgs/development/libraries/qrencode/default.nix
index 83c20fcd5120..ba6c5066d068 100644
--- a/pkgs/development/libraries/qrencode/default.nix
+++ b/pkgs/development/libraries/qrencode/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       such as a mobile phone with CCD.
     '';
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ adolfogc yana ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
     mainProgram = "qrencode";
   };
