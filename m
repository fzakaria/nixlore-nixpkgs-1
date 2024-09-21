From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gromit-mpx: add changelog to meta
Date: Sat, 21 Sep 2024 16:49:11 +0000
Message-ID: <343538.patch.0beb348e82c1@nixpkgs.nixlore.dev>
In-Reply-To: <343538@nixpkgs.nixlore.dev>
References: <343538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343538/commits/0beb348e82c1e7c80c21ec3ea861591c28e24f52
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 24f089632f20..32fb0ee96d08 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       to make annotations on the screen.
     '';
     homepage = "https://github.com/bk138/gromit-mpx";
+    changelog = "https://github.com/bk138/gromit-mpx/blob/${finalAttrs.version}/NEWS.md";
     maintainers = with maintainers; [ pjones ];
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
