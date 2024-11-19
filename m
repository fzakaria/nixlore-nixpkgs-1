From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oggvideotools: set meta.platforms
Date: Tue, 19 Nov 2024 02:47:22 +0000
Message-ID: <357139.patch.4548a003bc82@nixpkgs.nixlore.dev>
In-Reply-To: <357139@nixpkgs.nixlore.dev>
References: <357139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357139/commits/4548a003bc8285100cbed6e9b233e2bf9a306748
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/oggvideotools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/og/oggvideotools/package.nix b/pkgs/by-name/og/oggvideotools/package.nix
index f13ca8a6d4b2..0f9b6d71b341 100644
--- a/pkgs/by-name/og/oggvideotools/package.nix
+++ b/pkgs/by-name/og/oggvideotools/package.nix
@@ -59,5 +59,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.streamnik.de/oggvideotools.html";
     license = licenses.gpl2Only;
     maintainers = [ ];
+    platforms = platforms.unix;
   };
 }
