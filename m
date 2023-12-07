From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ccid: update meta.{description,license}
Date: Thu, 07 Dec 2023 13:14:13 +0000
Message-ID: <272682.patch.1270c8e9033a@nixpkgs.nixlore.dev>
In-Reply-To: <272682@nixpkgs.nixlore.dev>
References: <272682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272682/commits/1270c8e9033ae44dc7e118eac92cc398577f4d6e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ccid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ccid/default.nix b/pkgs/tools/security/ccid/default.nix
index d97e6b378abf..04d45725a5e7 100644
--- a/pkgs/tools/security/ccid/default.nix
+++ b/pkgs/tools/security/ccid/default.nix
@@ -38,9 +38,9 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "ccid drivers for pcsclite";
+    description = "PC/SC driver for USB CCID smart card readers";
     homepage = "https://ccid.apdu.fr/";
-    license = licenses.gpl2Plus;
+    license = licenses.lgpl21Plus;
     platforms = platforms.unix;
   };
 }
