From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libconfig: adopt package by stv0g
Date: Sun, 27 Oct 2024 10:22:15 +0000
Message-ID: <351618.patch.1eaa723200b9@nixpkgs.nixlore.dev>
In-Reply-To: <351618@nixpkgs.nixlore.dev>
References: <351618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351618/commits/1eaa723200b97fe2738336c939c911ef924dd482
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libconfig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libconfig/default.nix b/pkgs/development/libraries/libconfig/default.nix
index 049b0c8f4fb8..0c828a38a694 100644
--- a/pkgs/development/libraries/libconfig/default.nix
+++ b/pkgs/development/libraries/libconfig/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.hyperrealm.com/libconfig";
     description = "Simple library for processing structured configuration files";
     license = licenses.lgpl3;
-    maintainers = [ ];
+    maintainers = with maintainers; [ stv0g ];
     platforms = platforms.all;
   };
 }
