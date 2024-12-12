From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvdwxc: update to new homepage
Date: Thu, 12 Dec 2024 21:22:43 +0000
Message-ID: <364722.patch.baf087503bbe@nixpkgs.nixlore.dev>
In-Reply-To: <364722@nixpkgs.nixlore.dev>
References: <364722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364722/commits/baf087503bbe6a2b22db0d5e1cc0817907318345
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream maintainers have informed me, that the old homepage has been taken over and should not be used anymore
---
 pkgs/by-name/li/libvdwxc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvdwxc/package.nix b/pkgs/by-name/li/libvdwxc/package.nix
index 20162f7e11d0..63c47dc481a5 100644
--- a/pkgs/by-name/li/libvdwxc/package.nix
+++ b/pkgs/by-name/li/libvdwxc/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
       lgpl3Plus
       bsd3
     ];
-    homepage = "https://libvdwxc.org/";
+    homepage = "https://libvdwxc.materialsmodeling.org/";
     platforms = platforms.unix;
     maintainers = [ maintainers.sheepforce ];
   };
