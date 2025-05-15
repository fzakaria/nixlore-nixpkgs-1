From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uemacs: format with nixfmt-rfc-style
Date: Thu, 15 May 2025 05:18:59 +0000
Message-ID: <407248.patch.65ef02cb141e@nixpkgs.nixlore.dev>
In-Reply-To: <407248@nixpkgs.nixlore.dev>
References: <407248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407248/commits/65ef02cb141ef4c9ae057f2118ccd1dbd9d67059
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uemacs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ue/uemacs/package.nix b/pkgs/by-name/ue/uemacs/package.nix
index 0be797814adb..b665aece99d6 100644
--- a/pkgs/by-name/ue/uemacs/package.nix
+++ b/pkgs/by-name/ue/uemacs/package.nix
@@ -24,7 +24,7 @@ gccStdenv.mkDerivation {
 
     substituteInPlace epath.h --replace "/usr/global/lib/" "$out/share/uemacs/"
   '';
-  
+
   makeFlags = [ "CC=${gccStdenv.cc.targetPrefix}cc" ];
 
   strictDeps = true;
