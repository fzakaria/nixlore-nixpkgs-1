From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Correct Maintainer string
Date: Sat, 09 Nov 2024 07:44:15 +0000
Message-ID: <354700.patch.df036848bbda@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/df036848bbdaa1e67865d3c211178e33a35266c4
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlmsg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
index 6ea85e96d075..aaad9f0a117b 100644
--- a/pkgs/by-name/dw/dwlmsg/package.nix
+++ b/pkgs/by-name/dw/dwlmsg/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "This tool allows for scripting of window manager features in DWL, It relies on the IPC patch for DWL";
     homepage = "https://codeberg.org/notchoc/dwlmsg";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ notchoc ];
+    maintainers = with maintainers; [ Person1873 ];
     platforms = platforms.all;
   };
 
