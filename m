From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ngspice: remove rongcuid from maintainers on his request (PR #352381)
Date: Wed, 30 Oct 2024 13:59:31 +0000
Message-ID: <352381.patch.8b37d453d0f7@nixpkgs.nixlore.dev>
In-Reply-To: <352381@nixpkgs.nixlore.dev>
References: <352381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352381/commits/8b37d453d0f71814db327f8b74fb4c8b0767b942
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libngspice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
index 1a31f88a6e9e..044d1b25fafe 100644
--- a/pkgs/development/libraries/libngspice/default.nix
+++ b/pkgs/development/libraries/libngspice/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     mainProgram = "ngspice";
     homepage = "http://ngspice.sourceforge.net";
     license = with licenses; [ bsd3 gpl2Plus lgpl2Plus ]; # See https://sourceforge.net/p/ngspice/ngspice/ci/master/tree/COPYING
-    maintainers = with maintainers; [ bgamari rongcuid ];
+    maintainers = with maintainers; [ bgamari ];
     platforms = platforms.unix;
   };
 }
