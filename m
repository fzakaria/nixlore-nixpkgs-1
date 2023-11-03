From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] xosview: set meta.mainProgram
Date: Fri, 03 Nov 2023 21:19:44 +0000
Message-ID: <265313.patch.72427dc656bf@nixpkgs.nixlore.dev>
In-Reply-To: <265313@nixpkgs.nixlore.dev>
References: <265313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265313/commits/72427dc656bf8757f330bf4bd6ed3bb1f83a0083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosview/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xo/xosview/package.nix b/pkgs/by-name/xo/xosview/package.nix
index 3b09b150a0fc..06f378cab466 100644
--- a/pkgs/by-name/xo/xosview/package.nix
+++ b/pkgs/by-name/xo/xosview/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.pogo.org.uk/~mark/xosview/";
     description = "A classic system monitoring tool";
     license = licenses.gpl2Plus;
+    mainProgram = "xosview";
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = with platforms; linux;
   };
