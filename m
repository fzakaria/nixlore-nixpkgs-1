From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libredirect: fix typo
Date: Thu, 27 Feb 2025 18:21:40 +0000
Message-ID: <385607.patch.388b3c37ee87@nixpkgs.nixlore.dev>
In-Reply-To: <385607@nixpkgs.nixlore.dev>
References: <385607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385607/commits/388b3c37ee8765ec6ed84c3fb5d21145c3ff56ae
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredirect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index ebc52708dded..a19d7151dd56 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -95,7 +95,7 @@ else
 
       ''
       + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-        # dylib will be rejected unless dylib rpath gets explictly set
+        # dylib will be rejected unless dylib rpath gets explicitly set
         install_name_tool \
           -change $libName $out/lib/$libName \
           $out/lib/$libName
