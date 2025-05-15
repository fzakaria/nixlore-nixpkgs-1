From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ibm-sw-tpm2: remove tomfitzhenry as maintainer
Date: Thu, 15 May 2025 13:31:38 +0000
Message-ID: <407356.patch.702c5f774358@nixpkgs.nixlore.dev>
In-Reply-To: <407356@nixpkgs.nixlore.dev>
References: <407356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407356/commits/702c5f774358bd5cb10ed29cde895a3c92cefbbe
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-sw-tpm2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-sw-tpm2/package.nix b/pkgs/by-name/ib/ibm-sw-tpm2/package.nix
index f5f83f4736eb..bcb5024daf36 100644
--- a/pkgs/by-name/ib/ibm-sw-tpm2/package.nix
+++ b/pkgs/by-name/ib/ibm-sw-tpm2/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     mainProgram = "tpm_server";
     homepage = "https://sourceforge.net/projects/ibmswtpm2/";
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ tomfitzhenry ];
+    maintainers = [ ];
     license = licenses.bsd3;
   };
 }
