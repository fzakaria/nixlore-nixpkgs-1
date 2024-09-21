From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gromit-mpx: add maintainer gepbird
Date: Sat, 21 Sep 2024 16:49:12 +0000
Message-ID: <343538.patch.2b37673f319d@nixpkgs.nixlore.dev>
In-Reply-To: <343538@nixpkgs.nixlore.dev>
References: <343538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343538/commits/2b37673f319d8b0f9254769df2e3567e9bbee4f8
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 32fb0ee96d08..bf6eaa17501f 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/bk138/gromit-mpx";
     changelog = "https://github.com/bk138/gromit-mpx/blob/${finalAttrs.version}/NEWS.md";
-    maintainers = with maintainers; [ pjones ];
+    maintainers = with maintainers; [
+      pjones
+      gepbird
+    ];
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     mainProgram = "gromit-mpx";
