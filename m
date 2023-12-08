From: "starzation" <145975416+starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] badlion-client: 3.15.0 -> 4.1.2
Date: Fri, 08 Dec 2023 06:30:55 +0000
Message-ID: <272828.patch.7daeb694efae@nixpkgs.nixlore.dev>
In-Reply-To: <272828@nixpkgs.nixlore.dev>
References: <272828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272828/commits/7daeb694efae1ea64078333d025fbfca856957a0
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/badlion-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
index 7b60608123e2..426f4957f4fa 100644
--- a/pkgs/games/badlion-client/default.nix
+++ b/pkgs/games/badlion-client/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "badlion-client";
-  version = "3.15.0";
+  version = "4.1.2";
 
   src = fetchurl {
-    url = "https://client-updates-cdn77.badlion.net/BadlionClient";
-    hash = "sha256-HqMgY9+Xnp4uSTWr//REZGv3p7ivwLX97vxGD5wqu9E=";
+    url = "https://web.archive.org/web/20240318143435/https://client-updates-cdn77.badlion.net/BadlionClient";
+    hash = "sha256-dayClA7dinwktioW7FSADJPqifN02Q8i5Jo/HfPGlp8=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
