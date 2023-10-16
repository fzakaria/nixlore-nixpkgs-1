From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] xosview: set meta.mainProgram
Date: Mon, 16 Oct 2023 13:01:29 +0000
Message-ID: <261410.patch.b9b47db21a68@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410/commits/b9b47db21a6858cba7e0525e789a267f13377a7c
X-GitHub-Login: nviets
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
