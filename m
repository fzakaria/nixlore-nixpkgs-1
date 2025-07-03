From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xbill: add platforms
Date: Thu, 03 Jul 2025 14:22:38 +0000
Message-ID: <422103.patch.dbcd3fcef426@nixpkgs.nixlore.dev>
In-Reply-To: <422103@nixpkgs.nixlore.dev>
References: <422103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422103/commits/dbcd3fcef426d58b8e9011ec9d6d7caa3dab06f9
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbill/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index fb2f4906bcb9..0663503c3162 100644
--- a/pkgs/by-name/xb/xbill/package.nix
+++ b/pkgs/by-name/xb/xbill/package.nix
@@ -82,5 +82,6 @@ stdenv.mkDerivation rec {
       operating system.
     '';
     mainProgram = "xbill";
+    platforms = lib.platforms.unix;
   };
 }
